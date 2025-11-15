import 'package:flutter/material.dart';

class StudentTasksScreen extends StatefulWidget {
  const StudentTasksScreen({super.key});

  @override
  State<StudentTasksScreen> createState() => _StudentTasksScreenState();
}

class _StudentTasksScreenState extends State<StudentTasksScreen> {
  int _selectedFilter = 0;
  int _selectedSubject = 0;
  bool _showFilterSheet = false;
  final Color primaryColor = const Color(0xFF013FC2);

  final List<String> _filters = ['All', 'Pending', 'Completed', 'Overdue'];
  final List<String> _subjects = [
    'All',
    'Math',
    'Science',
    'English',
    'History',
    'Physics',
    'Chemistry',
    'Biology',
  ];

  final List<String> _types = ['All', 'Homework', 'Assignment', 'Quiz'];
  final List<String> _timeFrames = ['All', 'Today', 'This Week', 'This Month'];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      // UPDATED FAB
      floatingActionButton: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: _showFilterSheet
            ? const SizedBox.shrink()
            : _buildFloatingActionButton(isSmall),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(isSmall, isMedium),
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.all(isSmall ? 16 : 20),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _buildWelcomeSection(isSmall, isMedium),
                        SizedBox(height: isSmall ? 20 : 24),
                        _buildFilterBar(isSmall),
                        SizedBox(height: isSmall ? 20 : 24),
                        _buildTaskStats(isSmall, isMedium),
                        SizedBox(height: isSmall ? 20 : 24),
                        _buildHomeworkSection(isSmall, isMedium),
                        SizedBox(height: isSmall ? 20 : 24),
                        _buildAssignmentsSection(isSmall, isMedium),
                        SizedBox(height: isSmall ? 20 : 24),
                        _buildQuizzesSection(isSmall, isMedium),
                        const SizedBox(height: 80),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomSheet: _showFilterSheet ? _buildFilterBottomSheet(isSmall) : null,
    );
  }

  Widget _buildFloatingActionButton(bool isSmall) {
    return FloatingActionButton(
      onPressed: _showFilterSheet
          ? null
          : () {
              // Add new task functionality
              _showAddTaskBottomSheet(isSmall);
            },
      backgroundColor: _showFilterSheet
          ? const Color(0xFF94A3B8)
          : primaryColor,
      foregroundColor: Colors.white,
      elevation: _showFilterSheet ? 2 : 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: _showFilterSheet ? const Color(0xFF94A3B8) : primaryColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(
          Icons.add,
          size: 24,
          color: _showFilterSheet ? const Color(0xFFE2E8F0) : Colors.white,
        ),
      ),
    );
  }

  void _showAddTaskBottomSheet(bool isSmall) {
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
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Add New Task',
                    style: TextStyle(
                      fontSize: isSmall ? 18 : 20,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFormField(
                      'Task Title',
                      'Enter task title',
                      Icons.title,
                    ),
                    SizedBox(height: isSmall ? 16 : 20),
                    _buildFormField(
                      'Description',
                      'Enter task description',
                      Icons.description,
                    ),
                    SizedBox(height: isSmall ? 16 : 20),
                    _buildDropdownField('Subject', _subjects.sublist(1)),
                    SizedBox(height: isSmall ? 16 : 20),
                    _buildDropdownField('Task Type', _types.sublist(1)),
                    SizedBox(height: isSmall ? 16 : 20),
                    _buildDateField('Due Date'),
                    SizedBox(height: isSmall ? 16 : 20),
                    _buildPrioritySelector(isSmall),
                    SizedBox(height: isSmall ? 30 : 40),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // Add task logic here
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        minimumSize: const Size(double.infinity, 56),
                      ),
                      child: Text(
                        'Create Task',
                        style: TextStyle(
                          fontSize: isSmall ? 16 : 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: isSmall ? 20 : 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField(String label, String hint, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
              prefixIcon: Icon(icon, color: const Color(0xFF64748B)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                hint: Text('Select $label'),
                items: options.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (_) {},
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: ListTile(
            leading: const Icon(Icons.calendar_today, color: Color(0xFF64748B)),
            title: const Text('Select date'),
            trailing: const Icon(Icons.arrow_drop_down),
            onTap: () {
              // Show date picker
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPrioritySelector(bool isSmall) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Priority',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildPriorityChip('High', const Color(0xFFEF4444), isSmall),
            SizedBox(width: isSmall ? 8 : 12),
            _buildPriorityChip('Medium', const Color(0xFFF59E0B), isSmall),
            SizedBox(width: isSmall ? 8 : 12),
            _buildPriorityChip('Low', const Color(0xFF10B981), isSmall),
          ],
        ),
      ],
    );
  }

  Widget _buildPriorityChip(String label, Color color, bool isSmall) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(Icons.circle, color: color, size: 16),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: isSmall ? 12 : 13,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(bool isSmall, bool isMedium) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isSmall ? 16 : 20,
          vertical: 12,
        ),
        child: Row(
          children: [
            // Back Button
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
                Icons.assignment_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),

            // Title Section
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "My Tasks",
                    style: TextStyle(
                      fontSize: isSmall ? 20 : 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                      letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    'Homework, Assignments & Quizzes',
                    style: TextStyle(
                      fontSize: isSmall ? 12 : 13,
                      color: const Color(0xFF64748B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Notification Icon
          ],
        ),
      ),
    );
  }

  Widget _buildFilterBar(bool isSmall) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 16 : 20,
        vertical: 12,
      ),
      child: Row(
        children: [
          // Filter Button
          Expanded(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => setState(() => _showFilterSheet = true),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.filter_alt_outlined,
                            size: 18,
                            color: const Color(0xFF64748B),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Filter',
                            style: TextStyle(
                              fontSize: isSmall ? 14 : 15,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF1E293B),
                            ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.arrow_drop_down,
                        color: const Color(0xFF64748B),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Sort Button
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE2E8F0)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.sort, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBottomSheet(bool isSmall) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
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
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter Tasks',
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() => _showFilterSheet = false),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFilterSection('Status', _filters, _selectedFilter, (
                    index,
                  ) {
                    setState(() => _selectedFilter = index);
                  }, isSmall),

                  const SizedBox(height: 24),
                  _buildFilterSection('Subject', _subjects, _selectedSubject, (
                    index,
                  ) {
                    setState(() => _selectedSubject = index);
                  }, isSmall),

                  const SizedBox(height: 24),
                  _buildFilterSection('Type', _types, 0, (index) {}, isSmall),

                  const SizedBox(height: 24),
                  _buildFilterSection(
                    'Time Frame',
                    _timeFrames,
                    0,
                    (index) {},
                    isSmall,
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // Apply Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _selectedFilter = 0;
                        _selectedSubject = 0;
                        _showFilterSheet = false;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    child: Text(
                      'Reset',
                      style: TextStyle(
                        fontSize: isSmall ? 14 : 16,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 3,
                  child: ElevatedButton(
                    onPressed: () => setState(() => _showFilterSheet = false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Apply Filters',
                      style: TextStyle(
                        fontSize: isSmall ? 14 : 16,
                        fontWeight: FontWeight.w600,
                      ),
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

  Widget _buildFilterSection(
    String title,
    List<String> options,
    int selectedIndex,
    Function(int) onTap,
    bool isSmall,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isSmall ? 16 : 17,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(options.length, (index) {
            final isSelected = selectedIndex == index;
            return FilterChip(
              selected: isSelected,
              onSelected: (selected) => onTap(index),
              label: Text(
                options[index],
                style: TextStyle(
                  fontSize: isSmall ? 13 : 14,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : const Color(0xFF64748B),
                ),
              ),
              backgroundColor: Colors.white,
              selectedColor: primaryColor,
              side: BorderSide(
                color: isSelected ? primaryColor : const Color(0xFFE2E8F0),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              checkmarkColor: Colors.white,
            );
          }),
        ),
      ],
    );
  }

  Widget _buildTaskStats(bool isSmall, bool isMedium) {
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
                'Task Statistics',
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
                  'This Week',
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
                child: _buildStatItem(
                  'Pending',
                  '8',
                  Icons.pending_actions_rounded,
                  primaryColor,
                  isSmall,
                ),
              ),
              SizedBox(width: isSmall ? 12 : 16),
              Expanded(
                child: _buildStatItem(
                  'Completed',
                  '12',
                  Icons.check_circle_rounded,
                  const Color(0xFF10B981),
                  isSmall,
                ),
              ),
              SizedBox(width: isSmall ? 12 : 16),
              Expanded(
                child: _buildStatItem(
                  'Overdue',
                  '2',
                  Icons.warning_rounded,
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

  Widget _buildStatItem(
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

  Widget _buildWelcomeSection(bool isSmall, bool isMedium) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 20 : 24),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(20),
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
                  'Task Overview',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: isSmall ? 6 : 8),
                Text(
                  'You have 8 pending tasks. Stay organized and keep progressing!',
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
                        '78% Completion Rate',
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
              Icons.task_alt_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeworkSection(bool isSmall, bool isMedium) {
    final homeworkList = [
      {
        'title': 'Algebra Practice Problems',
        'subject': 'Mathematics',
        'dueDate': 'Today, 5:00 PM',
        'status': 'pending',
        'priority': 'high',
        'description': 'Complete exercises 1-20 from chapter 5',
      },
      {
        'title': 'Chemistry Lab Report',
        'subject': 'Science',
        'dueDate': 'Tomorrow, 9:00 AM',
        'status': 'pending',
        'priority': 'medium',
        'description': 'Write lab report for experiment 3B',
      },
    ];

    return Column(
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
                Icons.assignment_rounded,
                color: Color(0xFFF59E0B),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              "Homework",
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
        ...homeworkList.map(
          (homework) => Column(
            children: [
              _buildHomeworkItem(homework, isSmall),
              if (homework != homeworkList.last)
                SizedBox(height: isSmall ? 12 : 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHomeworkItem(Map<String, dynamic> homework, bool isSmall) {
    final priorityColor = homework['priority'] == 'high'
        ? const Color(0xFFEF4444)
        : homework['priority'] == 'medium'
        ? const Color(0xFFF59E0B)
        : const Color(0xFF10B981);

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: priorityColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.assignment_rounded,
                  color: priorityColor,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  homework['title'],
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  homework['priority'].toString().toUpperCase(),
                  style: TextStyle(
                    color: const Color(0xFFF59E0B),
                    fontSize: isSmall ? 10 : 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 8 : 12),
          Text(
            homework['description'],
            style: TextStyle(
              fontSize: isSmall ? 13 : 14,
              color: const Color(0xFF64748B),
            ),
          ),
          SizedBox(height: isSmall ? 12 : 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  homework['subject'],
                  style: TextStyle(
                    fontSize: isSmall ? 11 : 12,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Spacer(),
              Icon(
                Icons.access_time_rounded,
                size: isSmall ? 14 : 16,
                color: const Color(0xFF94A3B8),
              ),
              const SizedBox(width: 4),
              Text(
                homework['dueDate'],
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 12 : 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(vertical: isSmall ? 10 : 12),
                  ),
                  child: Text(
                    'Start Homework',
                    style: TextStyle(
                      fontSize: isSmall ? 13 : 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: isSmall ? 44 : 48,
                height: isSmall ? 44 : 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.more_vert_rounded),
                  onPressed: () {},
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAssignmentsSection(bool isSmall, bool isMedium) {
    return Column(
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
                Icons.upload_file_rounded,
                color: primaryColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              "Assignment Submissions",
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
        _buildUploadCard(isSmall, isMedium),
      ],
    );
  }

  Widget _buildUploadCard(bool isSmall, bool isMedium) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 20 : 24),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(isSmall ? 16 : 20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.cloud_upload_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
          SizedBox(height: isSmall ? 12 : 16),
          Text(
            'Submit Assignment',
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmall ? 18 : 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: isSmall ? 6 : 8),
          Text(
            'Upload your completed assignments in PDF, DOC, or image format',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: isSmall ? 13 : 14,
            ),
          ),
          SizedBox(height: isSmall ? 16 : 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(vertical: isSmall ? 12 : 14),
                  ),
                  child: Text(
                    'Upload Files',
                    style: TextStyle(
                      fontSize: isSmall ? 14 : 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuizzesSection(bool isSmall, bool isMedium) {
    final quizzes = [
      {
        'title': 'Algebra Basics Quiz',
        'subject': 'Mathematics',
        'duration': '30 mins',
        'questions': '20',
        'status': 'available',
        'score': '-',
      },
      {
        'title': 'Chemistry Elements Test',
        'subject': 'Science',
        'duration': '45 mins',
        'questions': '25',
        'status': 'completed',
        'score': '85%',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.quiz_rounded,
                color: Color(0xFF10B981),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              "Online Quizzes",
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
        ...quizzes.map(
          (quiz) => Column(
            children: [
              _buildQuizItem(quiz, isSmall),
              if (quiz != quizzes.last) SizedBox(height: isSmall ? 12 : 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuizItem(Map<String, dynamic> quiz, bool isSmall) {
    final isCompleted = quiz['status'] == 'completed';
    final scoreColor = quiz['score'] == '85%'
        ? const Color(0xFF10B981)
        : const Color(0xFF94A3B8);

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.quiz_rounded, color: primaryColor, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  quiz['title'],
                  style: TextStyle(
                    fontSize: isSmall ? 15 : 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                ),
              ),
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scoreColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    quiz['score'],
                    style: TextStyle(
                      color: scoreColor,
                      fontSize: isSmall ? 12 : 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: isSmall ? 12 : 16),
          Row(
            children: [
              _buildQuizDetail(Icons.timer_rounded, quiz['duration'], isSmall),
              SizedBox(width: isSmall ? 12 : 16),
              _buildQuizDetail(
                Icons.format_list_numbered_rounded,
                '${quiz['questions']} Qs',
                isSmall,
              ),
              SizedBox(width: isSmall ? 12 : 16),
              _buildQuizDetail(Icons.school_rounded, quiz['subject'], isSmall),
            ],
          ),
          SizedBox(height: isSmall ? 12 : 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  quiz['subject'],
                  style: TextStyle(
                    fontSize: isSmall ? 11 : 12,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Spacer(),
              if (!isCompleted)
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmall ? 16 : 20,
                      vertical: isSmall ? 8 : 10,
                    ),
                  ),
                  child: Text(
                    'Start Quiz',
                    style: TextStyle(
                      fontSize: isSmall ? 12 : 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              if (isCompleted)
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primaryColor,
                    side: BorderSide(color: primaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmall ? 16 : 20,
                      vertical: isSmall ? 8 : 10,
                    ),
                  ),
                  child: Text(
                    'View Results',
                    style: TextStyle(
                      fontSize: isSmall ? 12 : 13,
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

  Widget _buildQuizDetail(IconData icon, String text, bool isSmall) {
    return Row(
      children: [
        Icon(icon, size: isSmall ? 14 : 16, color: const Color(0xFF94A3B8)),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: isSmall ? 11 : 12,
            color: const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }
}
