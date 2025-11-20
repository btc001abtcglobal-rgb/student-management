import 'package:flutter/material.dart';
import 'package:student_management/features/academics/student_%20academics_screen.dart';
import 'package:student_management/features/academics/student_task.dart';
import 'package:student_management/features/academics/teacher_academics_screen.dart';
import 'package:student_management/features/academics/teacher_attendance_screen.dart';
import 'package:student_management/features/auth/presentation/forgot_password_screen.dart';
import 'package:student_management/features/auth/presentation/role_based_screen.dart';
import 'package:student_management/features/auth/presentation/student_profile.dart';
import 'package:student_management/features/auth/presentation/teacher_profile_screen.dart';
import 'package:student_management/features/dashboard/parents_dashboard.dart';
import 'package:student_management/features/dashboard/student_dashboard_screen.dart';
import 'package:student_management/features/dashboard/teacher.dashbaord.dart';
import 'package:student_management/features/navigation/parent/parent_main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student App',
      theme: ThemeData(
        fontFamily: 'SF Pro', // optional
        useMaterial3: true,
      ),
      home: const TeacherHomeScreen(),
      // home: const ForgotPasswordScreen(),
    );
  }
}

// This is the shell that holds the BottomNavigationBar
class BottomNavShell extends StatefulWidget {
  const BottomNavShell({super.key});

  @override
  State<BottomNavShell> createState() => _BottomNavShellState();
}

class _BottomNavShellState extends State<BottomNavShell> {
  int _selectedIndex = 0;
  final Color primaryColor = const Color(0xFF013FC2);

  // List of pages (you can add more later)
  static const List<Widget> _pages = <Widget>[
    AcademicsScreen(),
    TeacherAttendanceScreen(),
    TeacherAcademicsScreen(),
    TeacherProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.dashboard_rounded, 'Dashboard', 0),
                _buildNavItem(Icons.school_rounded, 'Academics', 1),
                _buildNavItem(Icons.assignment_rounded, 'Tasks', 2),
                _buildNavItem(Icons.person_rounded, 'Profile', 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? primaryColor.withOpacity(0.1) // Using primaryColor
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 26,
              color: isSelected
                  ? primaryColor // Using primaryColor
                  : const Color(0xFF94A3B8),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? primaryColor // Using primaryColor
                    : const Color(0xFF94A3B8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
