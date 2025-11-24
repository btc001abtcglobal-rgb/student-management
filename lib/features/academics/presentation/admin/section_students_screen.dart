// section_students_screen.dart
import 'package:flutter/material.dart';
import 'package:student_management/features/academics/presentation/admin/student_profile_screen.dart';

class SectionStudentsScreen extends StatefulWidget {
  final String className;
  final String sectionName;
  final List<Map<String, dynamic>> students;

  const SectionStudentsScreen({
    super.key,
    required this.className,
    required this.sectionName,
    required this.students,
  });

  @override
  State<SectionStudentsScreen> createState() => _SectionStudentsScreenState();
}

class _SectionStudentsScreenState extends State<SectionStudentsScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);
  final Color successColor = const Color(0xFF10B981);
  final Color warningColor = const Color(0xFFF59E0B);

  String _searchQuery = '';

  List<Map<String, dynamic>> get _filteredStudents {
    if (_searchQuery.isEmpty) return widget.students;

    return widget.students.where((student) {
      final name = student['name'].toString().toLowerCase();
      final rollNo = student['rollNo'].toString().toLowerCase();
      final id = student['id'].toString().toLowerCase();
      final query = _searchQuery.toLowerCase();

      return name.contains(query) ||
          rollNo.contains(query) ||
          id.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          '${widget.className}${widget.sectionName} Students',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: surfaceColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(isSmall ? 16 : 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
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
                  Icon(Icons.search_rounded, color: textSecondary, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Search students...",
                        hintStyle: TextStyle(
                          color: textSecondary,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Students Count
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 20),
            child: Row(
              children: [
                Text(
                  "Student Records",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_filteredStudents.length} students',
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Students List
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 20),
              itemCount: _filteredStudents.length,
              itemBuilder: (context, index) {
                final student = _filteredStudents[index];
                return GestureDetector(
                  onTap: () {
                    _viewStudentProfile(student);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: _buildStudentCard(student, isSmall),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentCard(Map<String, dynamic> student, bool isSmall) {
    return Container(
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
      child: Row(
        children: [
          // Avatar
          Container(
            width: isSmall ? 50 : 56,
            height: isSmall ? 50 : 56,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.person_rounded,
              color: primaryColor,
              size: isSmall ? 24 : 28,
            ),
          ),
          const SizedBox(width: 16),

          // Student Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student['name'],
                  style: TextStyle(
                    fontSize: isSmall ? 16 : 17,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'Roll: ${student['rollNo']} • ID: ${student['id']}',
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _buildStatusChip(
                      '${student['attendance']} Attendance',
                      primaryColor,
                    ),
                    _buildStatusChip(
                      student['fees'] == 'paid' ? 'Fees Paid' : 'Fees Pending',
                      student['fees'] == 'paid' ? successColor : warningColor,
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
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: successColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  student['status'].toString().toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    color: successColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildActionButton(
                    Icons.email_rounded,
                    () => _sendEmail(student),
                  ),
                  const SizedBox(width: 8),
                  _buildActionButton(
                    Icons.more_vert_rounded,
                    () => _showStudentOptions(student),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: textSecondary),
      ),
    );
  }

  void _sendEmail(Map<String, dynamic> student) {
    // Implement send email functionality
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Send email to ${student['name']}')));
  }

  void _showStudentOptions(Map<String, dynamic> student) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.visibility_rounded, color: primaryColor),
              title: const Text('View Profile'),
              onTap: () {
                Navigator.of(context).pop();
                _viewStudentProfile(student);
              },
            ),
            ListTile(
              leading: Icon(Icons.edit_rounded, color: primaryColor),
              title: const Text('Edit Details'),
              onTap: () {
                Navigator.of(context).pop();
                _editStudent(student);
              },
            ),
            ListTile(
              leading: Icon(Icons.email_rounded, color: primaryColor),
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

  void _viewStudentProfile(Map<String, dynamic> student) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => StudentProfileScreen(
          student: student,
          className: widget.className,
          sectionName: widget.sectionName,
        ),
      ),
    );
  }

  void _editStudent(Map<String, dynamic> student) {
    // Implement edit student
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Edit ${student['name']} details')));
  }
}
