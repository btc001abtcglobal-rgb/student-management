import 'package:flutter/material.dart';
import 'package:student_management/features/academics/presentation/admin/add_teacher_screen.dart';
import 'package:student_management/features/academics/presentation/admin/teacher_details_screen.dart';

// Data Models
class Teacher {
  final String id;
  final String employeeId;
  final String name;
  final String subject;
  final List<String> subjects;
  final String department;
  final String email;
  final String phone;
  final String experience;
  final String qualification;
  final String classes;
  final String classTeacher;
  final String status;
  final String designation;
  final String joinDate;
  final String avatar;

  const Teacher({
    required this.id,
    required this.employeeId,
    required this.name,
    required this.subject,
    required this.subjects,
    required this.department,
    required this.email,
    required this.phone,
    required this.experience,
    required this.qualification,
    required this.classes,
    required this.classTeacher,
    required this.status,
    required this.designation,
    required this.joinDate,
    required this.avatar,
  });

  factory Teacher.fromMap(Map<String, dynamic> map) {
    return Teacher(
      id: map['id'] as String,
      employeeId: map['employeeId'] as String,
      name: map['name'] as String,
      subject: map['subject'] as String,
      subjects: List<String>.from(map['subjects']),
      department: map['department'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String,
      experience: map['experience'] as String,
      qualification: map['qualification'] as String,
      classes: map['classes'] as String,
      classTeacher: map['classTeacher'] as String,
      status: map['status'] as String,
      designation: map['designation'] as String,
      joinDate: map['joinDate'] as String,
      avatar: map['avatar'] as String,
    );
  }
}

// Filter State Management
class FilterState {
  final String searchQuery;
  final String selectedDepartment;
  final String selectedStatus;
  final String selectedClass;
  final String selectedDesignation;
  final List<String> selectedSubjects;
  final int currentFilterIndex;

  const FilterState({
    this.searchQuery = '',
    this.selectedDepartment = 'All',
    this.selectedStatus = 'All',
    this.selectedClass = 'All',
    this.selectedDesignation = 'All',
    this.selectedSubjects = const [],
    this.currentFilterIndex = 0,
  });

  FilterState copyWith({
    String? searchQuery,
    String? selectedDepartment,
    String? selectedStatus,
    String? selectedClass,
    String? selectedDesignation,
    List<String>? selectedSubjects,
    int? currentFilterIndex,
  }) {
    return FilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedDepartment: selectedDepartment ?? this.selectedDepartment,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      selectedClass: selectedClass ?? this.selectedClass,
      selectedDesignation: selectedDesignation ?? this.selectedDesignation,
      selectedSubjects: selectedSubjects ?? this.selectedSubjects,
      currentFilterIndex: currentFilterIndex ?? this.currentFilterIndex,
    );
  }

  bool get hasActiveFilters =>
      selectedDepartment != 'All' ||
      selectedStatus != 'All' ||
      selectedClass != 'All' ||
      selectedDesignation != 'All' ||
      selectedSubjects.isNotEmpty;
}

// Filter Options Repository
class FilterOptionsRepository {
  static const List<String> departments = [
    'All',
    'Science',
    'Arts',
    'Commerce',
    'Physical Education',
    'Languages',
  ];

  static const List<String> statusOptions = [
    'All',
    'Active',
    'Inactive',
    'On Leave',
    'Retired',
  ];

  static const List<String> classOptions = [
    'All',
    'Class 1 - Section A',
    'Class 1 - Section B',
    'Class 2 - Section A',
    'Class 2 - Section B',
    'Class 3 - Section A',
    'Class 3 - Section B',
    'Class 4 - Section A',
    'Class 4 - Section B',
    'Class 5 - Section A',
    'Class 5 - Section B',
    'Class 6 - Section A',
    'Class 6 - Section B',
    'Class 7 - Section A',
    'Class 7 - Section B',
    'Class 8 - Section A',
    'Class 8 - Section B',
    'Class 9 - Section A',
    'Class 9 - Section B',
    'Class 10 - Section A',
    'Class 10 - Section B',
    'Class 11 - Science',
    'Class 11 - Commerce',
    'Class 11 - Arts',
    'Class 12 - Science',
    'Class 12 - Commerce',
    'Class 12 - Arts',
  ];

  static const List<String> designationOptions = [
    'All',
    'Teacher',
    'Senior Teacher',
    'HOD',
    'Coordinator',
    'Vice Principal',
    'Principal',
  ];

  static const List<String> subjectOptions = [
    'Mathematics',
    'Physics',
    'Chemistry',
    'Biology',
    'Computer Science',
    'English',
    'Hindi',
    'Sanskrit',
    'Social Studies',
    'History',
    'Geography',
    'Economics',
    'Business Studies',
    'Accountancy',
    'Physical Education',
    'Art',
    'Music',
    'Dance',
  ];
}

// Teacher Data Repository
class TeacherDataRepository {
  static final List<Teacher> teachers = [
    Teacher.fromMap({
      'id': 'T001',
      'employeeId': 'EMP001',
      'name': 'Dr. Rajesh Kumar',
      'subject': 'Mathematics',
      'subjects': ['Mathematics', 'Advanced Mathematics'],
      'department': 'Science',
      'email': 'rajesh.kumar@schooldemo.com',
      'phone': '+91 9876543210',
      'experience': '8 years',
      'qualification': 'M.Sc, B.Ed',
      'classes': '11th, 12th',
      'classTeacher': 'Class 11 - Science',
      'status': 'active',
      'designation': 'Senior Teacher',
      'joinDate': '2022-01-15',
      'avatar':
          'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150&h=150&fit=crop&crop=face',
    }),
    Teacher.fromMap({
      'id': 'T002',
      'employeeId': 'EMP002',
      'name': 'Ms. Priya Sharma',
      'subject': 'English Literature',
      'subjects': ['English', 'English Literature'],
      'department': 'Arts',
      'email': 'priya.sharma@schooldemo.com',
      'phone': '+91 9876543211',
      'experience': '6 years',
      'qualification': 'M.A. English, B.Ed',
      'classes': '9th, 10th',
      'classTeacher': 'Class 9 - Section A',
      'status': 'active',
      'designation': 'Teacher',
      'joinDate': '2021-03-20',
      'avatar':
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&h=150&fit=crop&crop=face',
    }),
    Teacher.fromMap({
      'id': 'T003',
      'employeeId': 'EMP003',
      'name': 'Mr. Amit Patel',
      'subject': 'Physics',
      'subjects': ['Physics', 'Applied Physics'],
      'department': 'Science',
      'email': 'amit.patel@schooldemo.com',
      'phone': '+91 9876543212',
      'experience': '12 years',
      'qualification': 'M.Sc Physics, B.Ed',
      'classes': '11th, 12th',
      'classTeacher': 'Class 12 - Science',
      'status': 'active',
      'designation': 'HOD',
      'joinDate': '2019-07-10',
      'avatar':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
    }),
    Teacher.fromMap({
      'id': 'T004',
      'employeeId': 'EMP004',
      'name': 'Mrs. Sunita Reddy',
      'subject': 'Chemistry',
      'subjects': ['Chemistry', 'Organic Chemistry'],
      'department': 'Science',
      'email': 'sunita.reddy@schooldemo.com',
      'phone': '+91 9876543213',
      'experience': '9 years',
      'qualification': 'M.Sc Chemistry, B.Ed',
      'classes': '10th, 11th',
      'classTeacher': 'Not Assigned',
      'status': 'onLeave',
      'designation': 'Senior Teacher',
      'joinDate': '2020-05-18',
      'avatar':
          'https://images.unsplash.com/photo-1554151228-14d9def656e4?w=150&h=150&fit=crop&crop=face',
    }),
    Teacher.fromMap({
      'id': 'T005',
      'employeeId': 'EMP005',
      'name': 'Mr. Vikram Singh',
      'subject': 'Computer Science',
      'subjects': ['Computer Science', 'Programming'],
      'department': 'Science',
      'email': 'vikram.singh@schooldemo.com',
      'phone': '+91 9876543214',
      'experience': '5 years',
      'qualification': 'M.Tech, B.Ed',
      'classes': '9th, 10th',
      'classTeacher': 'Class 10 - Section B',
      'status': 'active',
      'designation': 'Teacher',
      'joinDate': '2023-01-08',
      'avatar':
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
    }),
    Teacher.fromMap({
      'id': 'T006',
      'employeeId': 'EMP006',
      'name': 'Ms. Anjali Mehta',
      'subject': 'Biology',
      'subjects': ['Biology', 'Botany', 'Zoology'],
      'department': 'Science',
      'email': 'anjali.mehta@schooldemo.com',
      'phone': '+91 9876543215',
      'experience': '7 years',
      'qualification': 'M.Sc Botany, B.Ed',
      'classes': '11th, 12th',
      'classTeacher': 'Not Assigned',
      'status': 'inactive',
      'designation': 'Teacher',
      'joinDate': '2021-08-22',
      'avatar':
          'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=150&h=150&fit=crop&crop=face',
    }),
  ];
}

// Teacher Filter Service
class TeacherFilterService {
  static List<Teacher> filterTeachers({
    required List<Teacher> teachers,
    required FilterState filterState,
  }) {
    List<Teacher> filtered = List.from(teachers);

    // Apply search filter
    if (filterState.searchQuery.isNotEmpty) {
      final query = filterState.searchQuery.toLowerCase();
      filtered = filtered.where((teacher) {
        return teacher.name.toLowerCase().contains(query) ||
            teacher.employeeId.toLowerCase().contains(query) ||
            teacher.subject.toLowerCase().contains(query) ||
            teacher.department.toLowerCase().contains(query) ||
            teacher.subjects.any(
              (subject) => subject.toLowerCase().contains(query),
            ) ||
            teacher.classTeacher.toLowerCase().contains(query);
      }).toList();
    }

    // Apply department filter
    if (filterState.selectedDepartment != 'All') {
      filtered = filtered
          .where(
            (teacher) => teacher.department == filterState.selectedDepartment,
          )
          .toList();
    }

    // Apply status filter
    if (filterState.selectedStatus != 'All') {
      filtered = filtered
          .where(
            (teacher) =>
                _getStatusText(teacher.status) == filterState.selectedStatus,
          )
          .toList();
    }

    // Apply class teacher filter
    if (filterState.selectedClass != 'All') {
      if (filterState.selectedClass == 'Class Teachers Only') {
        filtered = filtered
            .where((teacher) => teacher.classTeacher != 'Not Assigned')
            .toList();
      } else {
        filtered = filtered
            .where(
              (teacher) => teacher.classTeacher == filterState.selectedClass,
            )
            .toList();
      }
    }

    // Apply designation filter
    if (filterState.selectedDesignation != 'All') {
      filtered = filtered
          .where(
            (teacher) => teacher.designation == filterState.selectedDesignation,
          )
          .toList();
    }

    // Apply subject filter (multi-select)
    if (filterState.selectedSubjects.isNotEmpty) {
      filtered = filtered.where((teacher) {
        return filterState.selectedSubjects.any(
          (subject) => teacher.subjects.any(
            (teacherSubject) =>
                teacherSubject.toLowerCase().contains(subject.toLowerCase()),
          ),
        );
      }).toList();
    }

    return filtered;
  }

  static String _getStatusText(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return 'Active';
      case 'onleave':
        return 'On Leave';
      case 'inactive':
        return 'Inactive';
      case 'retired':
        return 'Retired';
      default:
        return status;
    }
  }
}

// UI Constants
class AppColors {
  static const Color primaryColor = Color(0xFF013FC2);
  static const Color secondaryColor = Color(0xFF6366F1);
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color errorColor = Color(0xFFEF4444);
}

// Reusable Widgets
class _IconButtonWidget extends StatelessWidget {
  final IconData icon;
  final bool isSmall;
  final VoidCallback onTap;

  const _IconButtonWidget({
    required this.icon,
    required this.isSmall,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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
}

class _StatItemWidget extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatItemWidget({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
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
}

class _EnhancedFilterChip extends StatelessWidget {
  final String label;
  final int index;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _EnhancedFilterChip({
    required this.label,
    required this.index,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryColor : AppColors.surfaceColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? AppColors.primaryColor
                  : const Color(0xFFE2E8F0),
              width: 1.5,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primaryColor.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: isSelected ? Colors.white : AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActiveFilterChip extends StatelessWidget {
  final String label;
  final VoidCallback onRemove;

  const _ActiveFilterChip({required this.label, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryColor.withOpacity(0.1),
            AppColors.primaryColor.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 14,
            color: AppColors.primaryColor,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onRemove,
            child: Icon(
              Icons.close_rounded,
              size: 14,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isSmall;

  const _InfoChip({
    required this.icon,
    required this.text,
    required this.isSmall,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppColors.primaryColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: isSmall ? 10 : 11,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: AppColors.textSecondary),
      ),
    );
  }
}

// Main Screen
class TeachersScreen extends StatefulWidget {
  const TeachersScreen({super.key});

  @override
  State<TeachersScreen> createState() => _TeachersScreenState();
}

class _TeachersScreenState extends State<TeachersScreen> {
  FilterState _filterState = const FilterState();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(isSmall),
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  _buildQuickStats(isSmall),
                  _buildSearchFilter(isSmall),
                  _buildAdvancedFilters(isSmall),
                  _buildTeachersHeader(isSmall),
                  _buildTeachersList(isSmall),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewTeacher,
        backgroundColor: AppColors.primaryColor,
        child: const Icon(Icons.person_add_rounded, color: Colors.white),
      ),
    );
  }

  // HEADER
  Widget _buildHeader(bool isSmall) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 20 : 24,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 25,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Back button
          _IconButtonWidget(
            icon: Icons.arrow_back_rounded,
            isSmall: isSmall,
            onTap: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 16),

          // Title & Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Teacher Management",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Manage all teaching staff",
                  style: TextStyle(
                    fontSize: isSmall ? 11 : 12.5,
                    color: AppColors.textSecondary.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),

          // Filter & More buttons
          Row(
            children: [
              _IconButtonWidget(
                icon: Icons.filter_list_rounded,
                isSmall: isSmall,
                onTap: _showAdvancedFilterDialog,
              ),
              const SizedBox(width: 10),
              _IconButtonWidget(
                icon: Icons.more_vert_rounded,
                isSmall: isSmall,
                onTap: _showMoreOptions,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // QUICK STATS
  Widget _buildQuickStats(bool isSmall) {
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
              colors: [AppColors.primaryColor, AppColors.secondaryColor],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryColor.withOpacity(0.3),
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
                  _StatItemWidget(
                    title: 'Total Teachers',
                    value: '68',
                    icon: Icons.people_alt_rounded,
                  ),
                  _StatItemWidget(
                    title: 'Active Today',
                    value: '62',
                    icon: Icons.check_circle_rounded,
                  ),
                  _StatItemWidget(
                    title: 'On Leave',
                    value: '6',
                    icon: Icons.beach_access_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "5 new teachers joined this month",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isSmall ? 12 : 13,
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
      ),
    );
  }

  // SEARCH AND FILTER
  Widget _buildSearchFilter(bool isSmall) {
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
            // Enhanced Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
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
                    Icons.search_rounded,
                    color: AppColors.textSecondary,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          _filterState = _filterState.copyWith(
                            searchQuery: value,
                          );
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Search teachers...",
                        hintStyle: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                  if (_filterState.searchQuery.isNotEmpty)
                    IconButton(
                      icon: Icon(
                        Icons.clear_rounded,
                        color: AppColors.textSecondary,
                        size: 18,
                      ),
                      onPressed: () {
                        setState(() {
                          _filterState = _filterState.copyWith(searchQuery: '');
                        });
                      },
                    ),
                  Container(
                    width: 1,
                    height: 24,
                    color: const Color(0xFFE2E8F0),
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.filter_alt_rounded,
                      color: AppColors.primaryColor,
                      size: 20,
                    ),
                    onPressed: _showAdvancedFilterDialog,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Enhanced Quick Filter Chips
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _EnhancedFilterChip(
                    label: 'All Teachers',
                    index: 0,
                    icon: Icons.people_alt_outlined,
                    isSelected: _filterState.currentFilterIndex == 0,
                    onTap: () => _applyQuickFilter(0),
                  ),
                  _EnhancedFilterChip(
                    label: 'Science',
                    index: 1,
                    icon: Icons.science_outlined,
                    isSelected: _filterState.currentFilterIndex == 1,
                    onTap: () => _applyQuickFilter(1),
                  ),
                  _EnhancedFilterChip(
                    label: 'Arts',
                    index: 2,
                    icon: Icons.palette_outlined,
                    isSelected: _filterState.currentFilterIndex == 2,
                    onTap: () => _applyQuickFilter(2),
                  ),
                  _EnhancedFilterChip(
                    label: 'On Leave',
                    index: 3,
                    icon: Icons.beach_access_outlined,
                    isSelected: _filterState.currentFilterIndex == 3,
                    onTap: () => _applyQuickFilter(3),
                  ),
                  _EnhancedFilterChip(
                    label: 'Class Teachers',
                    index: 4,
                    icon: Icons.class_outlined,
                    isSelected: _filterState.currentFilterIndex == 4,
                    onTap: () => _applyQuickFilter(4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _applyQuickFilter(int index) {
    setState(() {
      _filterState = _filterState.copyWith(currentFilterIndex: index);

      switch (index) {
        case 0:
          _clearAllFilters();
          break;
        case 1:
          _filterState = _filterState.copyWith(selectedDepartment: 'Science');
          break;
        case 2:
          _filterState = _filterState.copyWith(selectedDepartment: 'Arts');
          break;
        case 3:
          _filterState = _filterState.copyWith(selectedStatus: 'On Leave');
          break;
        case 4:
          _filterState = _filterState.copyWith(
            selectedClass: 'Class Teachers Only',
          );
          break;
      }
    });
  }

  // ADVANCED FILTERS
  Widget _buildAdvancedFilters(bool isSmall) {
    if (!_filterState.hasActiveFilters) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(isSmall ? 20 : 24, 8, isSmall ? 20 : 24, 8),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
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
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.filter_alt_rounded,
                        color: AppColors.primaryColor,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Active Filters',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: _clearAllFilters,
                        child: Text(
                          'Clear All',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.errorColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _buildActiveFilterChips(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildActiveFilterChips() {
    final chips = <Widget>[];

    if (_filterState.selectedDepartment != 'All') {
      chips.add(
        _ActiveFilterChip(
          label: 'Department: ${_filterState.selectedDepartment}',
          onRemove: () => setState(() {
            _filterState = _filterState.copyWith(selectedDepartment: 'All');
          }),
        ),
      );
    }

    if (_filterState.selectedStatus != 'All') {
      chips.add(
        _ActiveFilterChip(
          label: 'Status: ${_filterState.selectedStatus}',
          onRemove: () => setState(() {
            _filterState = _filterState.copyWith(selectedStatus: 'All');
          }),
        ),
      );
    }

    if (_filterState.selectedClass != 'All' &&
        _filterState.selectedClass != 'Class Teachers Only') {
      final displayClass = _filterState.selectedClass.length > 25
          ? '${_filterState.selectedClass.substring(0, 25)}...'
          : _filterState.selectedClass;
      chips.add(
        _ActiveFilterChip(
          label: 'Class: $displayClass',
          onRemove: () => setState(() {
            _filterState = _filterState.copyWith(selectedClass: 'All');
          }),
        ),
      );
    }

    if (_filterState.selectedDesignation != 'All') {
      chips.add(
        _ActiveFilterChip(
          label: 'Role: ${_filterState.selectedDesignation}',
          onRemove: () => setState(() {
            _filterState = _filterState.copyWith(selectedDesignation: 'All');
          }),
        ),
      );
    }

    for (final subject in _filterState.selectedSubjects) {
      chips.add(
        _ActiveFilterChip(
          label: 'Subject: $subject',
          onRemove: () => setState(() {
            final newSubjects = List<String>.from(
              _filterState.selectedSubjects,
            );
            newSubjects.remove(subject);
            _filterState = _filterState.copyWith(selectedSubjects: newSubjects);
          }),
        ),
      );
    }

    return chips;
  }

  // TEACHERS LIST HEADER
  Widget _buildTeachersHeader(bool isSmall) {
    final filteredTeachers = _getFilteredTeachers();

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(isSmall ? 20 : 24, 16, isSmall ? 20 : 24, 8),
      sliver: SliverToBoxAdapter(
        child: Row(
          children: [
            Text(
              "Teaching Staff",
              style: TextStyle(
                fontSize: isSmall ? 18 : 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            Text(
              '${filteredTeachers.length} teachers',
              style: TextStyle(
                fontSize: isSmall ? 13 : 14,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TEACHERS LIST
  Widget _buildTeachersList(bool isSmall) {
    final filteredTeachers = _getFilteredTeachers();

    if (filteredTeachers.isEmpty) {
      return SliverPadding(
        padding: EdgeInsets.fromLTRB(
          isSmall ? 20 : 24,
          20,
          isSmall ? 20 : 24,
          16,
        ),
        sliver: SliverToBoxAdapter(child: _buildEmptyState()),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(isSmall ? 20 : 24, 8, isSmall ? 20 : 24, 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: _buildTeacherCard(filteredTeachers[index], isSmall),
          ),
          childCount: filteredTeachers.length,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 64,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'No teachers found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search criteria or filters',
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _clearAllFilters,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: const Text(
              'Clear All Filters',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // TEACHER CARD
  Widget _buildTeacherCard(Teacher teacher, bool isSmall) {
    return GestureDetector(
      onTap: () {
        // Use the current context from the widget
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TeacherDetailsPage(
              teacher: teacher,
              className: "11", // You need to provide the actual class name
              sectionName: "A", // You need to provide the actual section name
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(isSmall ? 16 : 20),
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              width: isSmall ? 45 : 50,
              height: isSmall ? 45 : 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.backgroundColor,
              ),
              clipBehavior: Clip.hardEdge,
              child: Image.network(
                teacher.avatar,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.backgroundColor,
                    child: Icon(Icons.person, color: AppColors.textSecondary),
                  );
                },
              ),
            ),

            const SizedBox(width: 16),

            // Teacher Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and Employee ID
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          teacher.name,
                          style: TextStyle(
                            fontSize: isSmall ? 16 : 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.backgroundColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          teacher.employeeId,
                          style: TextStyle(
                            fontSize: 9,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Subject, Department, Designation
                  Wrap(
                    spacing: 6,
                    runSpacing: 2,
                    children: [
                      Text(
                        teacher.subject,
                        style: TextStyle(
                          fontSize: isSmall ? 11 : 12,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '•',
                        style: TextStyle(
                          fontSize: isSmall ? 11 : 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        teacher.department,
                        style: TextStyle(
                          fontSize: isSmall ? 11 : 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        '•',
                        style: TextStyle(
                          fontSize: isSmall ? 11 : 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        teacher.designation,
                        style: TextStyle(
                          fontSize: isSmall ? 11 : 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Class and Experience
                  Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    children: [
                      if (teacher.classTeacher != 'Not Assigned')
                        _InfoChip(
                          icon: Icons.class_rounded,
                          text: teacher.classTeacher,
                          isSmall: isSmall,
                        ),
                      _InfoChip(
                        icon: Icons.work_outline_rounded,
                        text: teacher.experience,
                        isSmall: isSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Status and Actions
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(teacher.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _getStatusText(teacher.status),
                    style: TextStyle(
                      fontSize: 11,
                      color: _getStatusColor(teacher.status),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _ActionButton(
                      icon: Icons.email_rounded,
                      onTap: () => _sendEmail(teacher),
                    ),
                    const SizedBox(width: 8),
                    _ActionButton(
                      icon: Icons.more_vert_rounded,
                      onTap: () => _showTeacherOptions(teacher),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ADVANCED FILTER DIALOG
  void _showAdvancedFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.filter_alt_rounded,
                    color: AppColors.primaryColor,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Filter Teachers',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: AppColors.textSecondary,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

            // Filter Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildFilterSection(
                      title: 'Department',
                      icon: Icons.business_center_rounded,
                      child: _buildCategoryGrid(
                        FilterOptionsRepository.departments,
                        _filterState.selectedDepartment,
                        (value) => setState(() {
                          _filterState = _filterState.copyWith(
                            selectedDepartment: value,
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildFilterSection(
                      title: 'Status',
                      icon: Icons.circle_rounded,
                      child: _buildCategoryGrid(
                        FilterOptionsRepository.statusOptions,
                        _filterState.selectedStatus,
                        (value) => setState(() {
                          _filterState = _filterState.copyWith(
                            selectedStatus: value,
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildFilterSection(
                      title: 'Designation',
                      icon: Icons.work_outline_rounded,
                      child: _buildCategoryGrid(
                        FilterOptionsRepository.designationOptions,
                        _filterState.selectedDesignation,
                        (value) => setState(() {
                          _filterState = _filterState.copyWith(
                            selectedDesignation: value,
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildFilterSection(
                      title: 'Class Teacher',
                      icon: Icons.class_rounded,
                      child: SizedBox(
                        height: 200,
                        child: ListView.builder(
                          itemCount:
                              FilterOptionsRepository.classOptions.length,
                          itemBuilder: (context, index) {
                            final option =
                                FilterOptionsRepository.classOptions[index];
                            final isSelected =
                                _filterState.selectedClass == option;
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Radio<String>(
                                value: option,
                                groupValue: _filterState.selectedClass,
                                onChanged: (value) {
                                  setState(() {
                                    _filterState = _filterState.copyWith(
                                      selectedClass: value!,
                                    );
                                  });
                                },
                                activeColor: AppColors.primaryColor,
                              ),
                              title: Text(
                                option,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textPrimary,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                              onTap: () {
                                setState(() {
                                  _filterState = _filterState.copyWith(
                                    selectedClass: option,
                                  );
                                });
                              },
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildFilterSection(
                      title: 'Subjects',
                      icon: Icons.subject_rounded,
                      child: Container(
                        height: 200,
                        decoration: BoxDecoration(
                          color: AppColors.backgroundColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: ListView.builder(
                          itemCount:
                              FilterOptionsRepository.subjectOptions.length,
                          itemBuilder: (context, index) {
                            final subject =
                                FilterOptionsRepository.subjectOptions[index];
                            final isSelected = _filterState.selectedSubjects
                                .contains(subject);
                            return CheckboxListTile(
                              title: Text(
                                subject,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textPrimary,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                              value: isSelected,
                              onChanged: (selected) {
                                setState(() {
                                  final newSubjects = List<String>.from(
                                    _filterState.selectedSubjects,
                                  );
                                  if (selected == true) {
                                    newSubjects.add(subject);
                                  } else {
                                    newSubjects.remove(subject);
                                  }
                                  _filterState = _filterState.copyWith(
                                    selectedSubjects: newSubjects,
                                  );
                                });
                              },
                              controlAffinity: ListTileControlAffinity.leading,
                              activeColor: AppColors.primaryColor,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            // Action Buttons
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                border: Border(
                  top: BorderSide(color: const Color(0xFFE2E8F0), width: 1),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _clearAllFilters,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(
                          color: AppColors.textSecondary.withOpacity(0.3),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Clear All',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Apply Filters',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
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

  Widget _buildFilterSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.primaryColor, size: 20),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }

  Widget _buildCategoryGrid(
    List<String> options,
    String selectedValue,
    ValueChanged<String> onChanged,
  ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((option) {
        final isSelected = selectedValue == option;
        return GestureDetector(
          onTap: () => onChanged(option),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? AppColors.primaryColor
                    : const Color(0xFFE2E8F0),
                width: 1.5,
              ),
            ),
            child: Text(
              option,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // Helper Methods
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return AppColors.successColor;
      case 'onleave':
        return AppColors.warningColor;
      case 'inactive':
        return AppColors.errorColor;
      case 'retired':
        return AppColors.textSecondary;
      default:
        return AppColors.textSecondary;
    }
  }

  String _getStatusText(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return 'Active';
      case 'onleave':
        return 'On Leave';
      case 'inactive':
        return 'Inactive';
      case 'retired':
        return 'Retired';
      default:
        return status;
    }
  }

  List<Teacher> _getFilteredTeachers() {
    return TeacherFilterService.filterTeachers(
      teachers: TeacherDataRepository.teachers,
      filterState: _filterState,
    );
  }

  void _clearAllFilters() {
    setState(() {
      _filterState = const FilterState();
    });
  }

  // In your TeachersScreen, update the _addNewTeacher method:
  void _addNewTeacher() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTeacherScreen()),
    );
  }

  void _showMoreOptions() {}
  void _sendEmail(Teacher teacher) {}
  void _showTeacherOptions(Teacher teacher) {}
  void _viewTeacherProfile(Teacher teacher) {}
  void _editTeacher(Teacher teacher) {}
  void _removeTeacher(Teacher teacher) {}
}
