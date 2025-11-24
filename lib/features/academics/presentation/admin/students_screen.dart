import 'dart:async';

import 'package:flutter/material.dart';
import 'package:student_management/features/academics/presentation/admin/add_student_screen.dart';
import 'package:student_management/features/academics/presentation/admin/student_profile_screen.dart';
import 'package:student_management/features/academics/presentation/admin/models/student_model.dart';
import 'package:student_management/features/academics/presentation/admin/widgets/student_components.dart';
import 'section_students_screen.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  // State management
  int _currentFilterIndex = 0;
  String _selectedClass = 'All';
  String _searchQuery = '';
  Timer? _debounce;

  bool _showSections = false;

  // Filter options
  final List<String> _filterOptions = [
    'All Students',
    'Class 12',
    'Class 11',
    'Class 10',
    'Class 9',
    'Class 8',
    'Class 7',
    'Pending Fees',
  ];

  // Class sections data
  final Map<String, List<ClassSection>> _classSections = {
    '12': [
      ClassSection(
        name: 'Class 12A',
        studentCount: 45,
        teacherName: 'Dr. Sharma',
      ),
      ClassSection(
        name: 'Class 12B',
        studentCount: 47,
        teacherName: 'Ms. Patel',
      ),
      ClassSection(
        name: 'Class 12C',
        studentCount: 46,
        teacherName: 'Mr. Kumar',
      ),
      ClassSection(
        name: 'Class 12D',
        studentCount: 47,
        teacherName: 'Mrs. Gupta',
      ),
    ],
    '11': [
      ClassSection(
        name: 'Class 11A',
        studentCount: 48,
        teacherName: 'Dr. Singh',
      ),
      ClassSection(
        name: 'Class 11B',
        studentCount: 48,
        teacherName: 'Ms. Reddy',
      ),
      ClassSection(
        name: 'Class 11C',
        studentCount: 48,
        teacherName: 'Mr. Joshi',
      ),
      ClassSection(
        name: 'Class 11D',
        studentCount: 48,
        teacherName: 'Mrs. Iyer',
      ),
    ],
    '10': [
      ClassSection(
        name: 'Class 10A',
        studentCount: 42,
        teacherName: 'Dr. Mehta',
      ),
      ClassSection(
        name: 'Class 10B',
        studentCount: 42,
        teacherName: 'Ms. Choudhary',
      ),
      ClassSection(
        name: 'Class 10C',
        studentCount: 42,
        teacherName: 'Mr. Nair',
      ),
      ClassSection(
        name: 'Class 10D',
        studentCount: 42,
        teacherName: 'Mrs. Rao',
      ),
      ClassSection(
        name: 'Class 10E',
        studentCount: 42,
        teacherName: 'Dr. Malhotra',
      ),
    ],
    '9': [
      ClassSection(
        name: 'Class 9A',
        studentCount: 45,
        teacherName: 'Dr. Kapoor',
      ),
      ClassSection(
        name: 'Class 9B',
        studentCount: 45,
        teacherName: 'Ms. Agarwal',
      ),
      ClassSection(
        name: 'Class 9C',
        studentCount: 45,
        teacherName: 'Mr. Srinivasan',
      ),
      ClassSection(
        name: 'Class 9D',
        studentCount: 45,
        teacherName: 'Mrs. Menon',
      ),
      ClassSection(
        name: 'Class 9E',
        studentCount: 45,
        teacherName: 'Dr. Chatterjee',
      ),
    ],
    '8': [
      ClassSection(
        name: 'Class 8A',
        studentCount: 49,
        teacherName: 'Dr. Banerjee',
      ),
      ClassSection(
        name: 'Class 8B',
        studentCount: 50,
        teacherName: 'Ms. Desai',
      ),
      ClassSection(
        name: 'Class 8C',
        studentCount: 49,
        teacherName: 'Mr. Pillai',
      ),
      ClassSection(
        name: 'Class 8D',
        studentCount: 50,
        teacherName: 'Mrs. Khanna',
      ),
    ],
    '7': [
      ClassSection(
        name: 'Class 7A',
        studentCount: 47,
        teacherName: 'Dr. Bansal',
      ),
      ClassSection(
        name: 'Class 7B',
        studentCount: 48,
        teacherName: 'Ms. Trivedi',
      ),
      ClassSection(
        name: 'Class 7C',
        studentCount: 47,
        teacherName: 'Mr. Subramanian',
      ),
      ClassSection(
        name: 'Class 7D',
        studentCount: 48,
        teacherName: 'Mrs. Chawla',
      ),
      ClassSection(
        name: 'Class 7E',
        studentCount: 47,
        teacherName: 'Dr. Mukherjee',
      ),
    ],
  };

  // Class distribution data
  final List<ClassDistribution> _classDistribution = [
    ClassDistribution(className: '12', totalStudents: 185, totalSections: 4),
    ClassDistribution(className: '11', totalStudents: 192, totalSections: 4),
    ClassDistribution(className: '10', totalStudents: 210, totalSections: 5),
    ClassDistribution(className: '9', totalStudents: 225, totalSections: 5),
    ClassDistribution(className: '8', totalStudents: 198, totalSections: 4),
    ClassDistribution(className: '7', totalStudents: 237, totalSections: 5),
  ];

  // Students data
  final List<Student> _students = [
    Student(
      id: 'STU001',
      name: 'Aarav Sharma',
      className: '12',
      section: 'A',
      rollNo: '01',
      attendance: '96%',
      feesStatus: 'paid',
      parentName: 'Rajesh Sharma',
      phone: '+91 9876543210',
      email: 'aarav.sharma@schooldemo.com',
      address: '123 Main Street, Mumbai',
      dob: DateTime(2006, 3, 15),
      joinDate: DateTime(2020, 4, 1),
      bloodGroup: 'O+',
      status: 'active',
    ),
    Student(
      id: 'STU002',
      name: 'Priya Patel',
      className: '11',
      section: 'B',
      rollNo: '15',
      attendance: '98%',
      feesStatus: 'paid',
      parentName: 'Sunita Patel',
      phone: '+91 9876543211',
      email: 'priya.patel@schooldemo.com',
      address: '456 Oak Avenue, Delhi',
      dob: DateTime(2007, 7, 22),
      joinDate: DateTime(2021, 6, 15),
      bloodGroup: 'A+',
      status: 'active',
    ),
    Student(
      id: 'STU003',
      name: 'Rohan Mehta',
      className: '10',
      section: 'C',
      rollNo: '23',
      attendance: '92%',
      feesStatus: 'pending',
      parentName: 'Sanjay Mehta',
      phone: '+91 9876543212',
      email: 'rohan.mehta@schooldemo.com',
      address: '789 Pine Road, Bangalore',
      dob: DateTime(2008, 1, 10),
      joinDate: DateTime(2022, 3, 20),
      bloodGroup: 'B+',
      status: 'active',
    ),
    Student(
      id: 'STU004',
      name: 'Sneha Reddy',
      className: '9',
      section: 'A',
      rollNo: '08',
      attendance: '95%',
      feesStatus: 'paid',
      parentName: 'Anil Reddy',
      phone: '+91 9876543213',
      email: 'sneha.reddy@schooldemo.com',
      address: '321 Elm Street, Hyderabad',
      dob: DateTime(2009, 9, 5),
      joinDate: DateTime(2023, 4, 10),
      bloodGroup: 'AB+',
      status: 'active',
    ),
    Student(
      id: 'STU005',
      name: 'Karan Singh',
      className: '8',
      section: 'B',
      rollNo: '12',
      attendance: '89%',
      feesStatus: 'pending',
      parentName: 'Vikram Singh',
      phone: '+91 9876543214',
      email: 'karan.singh@schooldemo.com',
      address: '654 Maple Lane, Pune',
      dob: DateTime(2010, 12, 18),
      joinDate: DateTime(2024, 1, 8),
      bloodGroup: 'O-',
      status: 'active',
    ),
    Student(
      id: 'STU006',
      name: 'Ananya Gupta',
      className: '7',
      section: 'C',
      rollNo: '05',
      attendance: '91%',
      feesStatus: 'paid',
      parentName: 'Rahul Gupta',
      phone: '+91 9876543215',
      email: 'ananya.gupta@schooldemo.com',
      address: '987 Cedar Road, Kolkata',
      dob: DateTime(2011, 6, 30),
      joinDate: DateTime(2024, 1, 8),
      bloodGroup: 'A-',
      status: 'active',
    ),
    Student(
      id: 'STU007',
      name: 'Vikram Joshi',
      className: '12',
      section: 'B',
      rollNo: '18',
      attendance: '94%',
      feesStatus: 'paid',
      parentName: 'Anil Joshi',
      phone: '+91 9876543216',
      email: 'vikram.joshi@schooldemo.com',
      address: '234 Rose Street, Chennai',
      dob: DateTime(2006, 8, 12),
      joinDate: DateTime(2020, 4, 1),
      bloodGroup: 'B+',
      status: 'active',
    ),
    Student(
      id: 'STU008',
      name: 'Neha Verma',
      className: '12',
      section: 'A',
      rollNo: '22',
      attendance: '97%',
      feesStatus: 'pending',
      parentName: 'Sunil Verma',
      phone: '+91 9876543217',
      email: 'neha.verma@schooldemo.com',
      address: '567 Lotus Road, Ahmedabad',
      dob: DateTime(2006, 11, 25),
      joinDate: DateTime(2020, 4, 1),
      bloodGroup: 'A+',
      status: 'active',
    ),
  ];

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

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
            StudentsHeader(
              isSmall: isSmall,
              onFilterTap: _showFilterOptions,
              onMoreTap: _showMoreOptions,
            ),

            // Main Content
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Horizontal Filter Tabs
                  FilterTabs(
                    options: _filterOptions,
                    selectedIndex: _currentFilterIndex,
                    onSelect: (index, option) {
                      setState(() {
                        _currentFilterIndex = index;
                        _handleFilterSelection(option);
                      });
                    },
                    isSmall: isSmall,
                  ),

                  // Search and Filter
                  SearchFilter(
                    onChanged: (value) {
                      if (_debounce?.isActive ?? false) _debounce!.cancel();

                      _debounce = Timer(const Duration(milliseconds: 150), () {
                        setState(() {
                          _searchQuery = value;
                        });
                      });
                    },
                    isSmall: isSmall,
                  ),

                  // Class Distribution
                  if (_searchQuery.isNotEmpty) ...[
                    _buildStudentsHeader(isSmall, isMedium),
                    _buildStudentsList(isSmall, isMedium),
                  ] else ...[
                    _buildClassDistribution(isSmall, isMedium),
                    _buildStudentsHeader(isSmall, isMedium),
                    _buildStudentsList(isSmall, isMedium),
                  ],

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
        onPressed: _addNewStudent,
        backgroundColor: primaryColor,
        child: const Icon(Icons.person_add_rounded, color: Colors.white),
      ),
    );
  }

  Widget _buildClassDistribution(bool isSmall, bool isMedium) {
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
                    _showSections
                        ? "Class $_selectedClass Sections"
                        : "Class Distribution",
                    style: TextStyle(
                      fontSize: isSmall ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const Spacer(),
                  if (_showSections)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _showSections = false;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.arrow_back_rounded,
                              size: 16,
                              color: textSecondary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Back',
                              style: TextStyle(
                                fontSize: 12,
                                color: textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 16),

              /// ⭐ Animated Grid Switch
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) {
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.0, 0.1),
                      end: Offset.zero,
                    ).animate(animation),
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: _showSections
                    ? SectionGrid(
                        key: ValueKey('sections_$_selectedClass'),
                        sections: _classSections[_selectedClass] ?? [],
                        isSmall: isSmall,
                        onSectionTap: (section) {
                          // Filter students for this specific class and section
                          final sectionStudents = _students
                              .where(
                                (student) =>
                                    student.className == section.classNumber &&
                                    student.section == section.sectionLetter,
                              )
                              .toList();

                          // Convert List<Student> to List<Map<String, dynamic>> for compatibility if needed
                          // But ideally SectionStudentsScreen should be updated to accept List<Student>
                          // For now, let's assume we need to update SectionStudentsScreen or convert
                          // Since I cannot see SectionStudentsScreen, I will assume I need to pass the list of students.
                          // However, the previous code passed a list of maps.
                          // I should probably update SectionStudentsScreen too, but it's not in the plan.
                          // I'll convert to map for now to be safe, or check if I can update the screen.
                          // Actually, I'll update the navigation to pass the Student objects if possible,
                          // but since I can't modify that file right now (it's not in the plan), I'll convert back to map for compatibility.

                          final studentsMapList = sectionStudents
                              .map(
                                (s) => {
                                  'id': s.id,
                                  'name': s.name,
                                  'class': s.className,
                                  'section': s.section,
                                  'rollNo': s.rollNo,
                                  'attendance': s.attendance,
                                  'fees': s.feesStatus,
                                  'parent': s.parentName,
                                  'phone': s.phone,
                                  'email': s.email,
                                  'address': s.address,
                                  'dob': s.dob.toIso8601String(),
                                  'joinDate': s.joinDate.toIso8601String(),
                                  'bloodGroup': s.bloodGroup,
                                  'status': s.status,
                                },
                              )
                              .toList();

                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => SectionStudentsScreen(
                                className: section.classNumber,
                                sectionName: section.sectionLetter,
                                students: studentsMapList,
                              ),
                            ),
                          );
                        },
                      )
                    : ClassDistributionGrid(
                        key: const ValueKey('classes'),
                        classes: _classDistribution,
                        isSmall: isSmall,
                        onClassTap: (classData) {
                          setState(() {
                            _showSections = true;
                            _selectedClass = classData.className;
                            _updateFilterForClass(classData.className);
                          });
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStudentsHeader(bool isSmall, bool isMedium) {
    return StudentsListHeader(
      count: _getFilteredStudents().length,
      isSmall: isSmall,
    );
  }

  Widget _buildStudentsList(bool isSmall, bool isMedium) {
    final filteredStudents = _getFilteredStudents();

    if (filteredStudents.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.only(top: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.search_off_rounded,
                size: 60,
                color: textSecondary,
              ),
              const SizedBox(height: 12),
              const Text(
                "No students found",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Try a different name, class, or ID",
                style: TextStyle(fontSize: 14, color: textSecondary),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(isSmall ? 20 : 24, 8, isSmall ? 20 : 24, 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final student = filteredStudents[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => _viewStudentProfile(student),
              onLongPress: () => _showStudentOptions(student),
              child: StudentCard(
                student: student,
                isSmall: isSmall,
                onEmailTap: () => _sendEmail(student),
                onMoreTap: () => _showStudentOptions(student),
              ),
            ),
          );
        }, childCount: filteredStudents.length),
      ),
    );
  }

  // FILTER HANDLING METHODS
  void _handleFilterSelection(String option) {
    setState(() {
      _showSections = false;

      if (option == 'All Students') {
        _selectedClass = 'All';
      } else if (option.startsWith('Class')) {
        _selectedClass = option.replaceAll('Class ', '');
        _showSections = true;
      } else if (option == 'Pending Fees') {
        _selectedClass = 'All';
      }
    });
  }

  void _updateFilterForClass(String classNumber) {
    final index = _filterOptions.indexWhere(
      (option) => option == 'Class $classNumber',
    );
    if (index != -1) {
      setState(() {
        _currentFilterIndex = index;
      });
    }
  }

  // STUDENT FILTERING
  List<Student> _getFilteredStudents() {
    List<Student> filtered = List.from(_students);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((student) {
        final name = student.name.toLowerCase();
        final studentClass = student.className.toLowerCase();
        final id = student.id.toLowerCase();
        final section = student.section.toLowerCase();
        final query = _searchQuery.toLowerCase();

        return name.contains(query) ||
            studentClass.contains(query) ||
            id.contains(query) ||
            section.contains(query);
      }).toList();
    }

    // Apply category filter
    final currentFilter = _filterOptions[_currentFilterIndex];

    if (currentFilter.startsWith('Class')) {
      final filterClass = currentFilter.replaceAll('Class ', '');
      filtered = filtered
          .where((student) => student.className == filterClass)
          .toList();
    } else if (currentFilter == 'Pending Fees') {
      filtered = filtered
          .where((student) => student.feesStatus == 'pending')
          .toList();
    }

    return filtered;
  }

  // BOTTOM SHEET FILTER
  void _showFilterOptions() {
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    "Filter Students",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                "Select Class Filter",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(_filterOptions.length, (index) {
                  final option = _filterOptions[index];
                  final isSelected = _currentFilterIndex == index;

                  return FilterChip(
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _currentFilterIndex = index;
                        _handleFilterSelection(option);
                      });
                      Navigator.of(context).pop();
                    },
                    label: Text(option),
                    backgroundColor: surfaceColor,
                    selectedColor: primaryColor,
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : textPrimary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? primaryColor
                            : const Color(0xFFE2E8F0),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  // OTHER METHODS
  void _addNewStudent() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const AddStudentScreen()));
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title Row
              Row(
                children: [
                  const Text(
                    "More Options",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded, color: textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // OPTION 1: View Reports
              ListTile(
                leading: const Icon(
                  Icons.bar_chart_rounded,
                  color: primaryColor,
                ),
                title: const Text("View Reports"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Add your logic
                },
              ),

              // OPTION 2: Export Data
              ListTile(
                leading: const Icon(
                  Icons.picture_as_pdf_rounded,
                  color: primaryColor,
                ),
                title: const Text("Export Data (PDF / Excel)"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Add your logic
                },
              ),

              // OPTION 3: Manage Classes & Sections
              ListTile(
                leading: const Icon(
                  Icons.view_module_rounded,
                  color: primaryColor,
                ),
                title: const Text("Manage Classes & Sections"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Add your logic
                },
              ),

              // OPTION 4: Send Announcement
              ListTile(
                leading: const Icon(
                  Icons.campaign_rounded,
                  color: primaryColor,
                ),
                title: const Text("Send Announcement"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Add your logic
                },
              ),

              // OPTION 5: Refresh Data
              ListTile(
                leading: const Icon(Icons.refresh_rounded, color: primaryColor),
                title: const Text("Refresh Data"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Add your refresh logic
                },
              ),

              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  void _sendEmail(Student student) {
    // Implement send email functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sending email to ${student.email}')),
    );
  }

  void _showStudentOptions(Student student) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.visibility_rounded,
                color: primaryColor,
              ),
              title: const Text('View Profile'),
              onTap: () {
                Navigator.of(context).pop();
                _viewStudentProfile(student);
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_rounded, color: primaryColor),
              title: const Text('Edit Details'),
              onTap: () {
                Navigator.of(context).pop();
                _editStudent(student);
              },
            ),
            ListTile(
              leading: const Icon(Icons.email_rounded, color: primaryColor),
              title: const Text('Send Message'),
              onTap: () {
                Navigator.of(context).pop();
                _sendEmail(student);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _viewStudentProfile(Student student) {
    // Convert Student back to map for compatibility if needed,
    // or update StudentProfileScreen to accept Student object.
    // Assuming StudentProfileScreen expects a Map based on previous code.
    final studentMap = {
      'id': student.id,
      'name': student.name,
      'class': student.className,
      'section': student.section,
      'rollNo': student.rollNo,
      'attendance': student.attendance,
      'fees': student.feesStatus,
      'parent': student.parentName,
      'phone': student.phone,
      'email': student.email,
      'address': student.address,
      'dob': student.dob.toIso8601String(),
      'joinDate': student.joinDate.toIso8601String(),
      'bloodGroup': student.bloodGroup,
      'status': student.status,
    };

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => StudentProfileScreen(
          student: studentMap,
          className: student.className,
          sectionName: student.section,
        ),
      ),
    );
  }

  void _editStudent(Student student) {
    // Implement edit student
  }
}
