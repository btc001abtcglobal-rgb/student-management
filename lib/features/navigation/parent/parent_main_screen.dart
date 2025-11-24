import 'package:flutter/material.dart';
import 'package:student_management/features/academics/presentation/parent/parents_attendance_screen.dart';
import 'package:student_management/features/academics/presentation/parent/parents_homeworks_screen.dart';
import 'package:student_management/features/academics/presentation/parent/parents_marks_screen.dart';
import 'package:student_management/features/auth/presentation/parent_profile.dart';
import 'package:student_management/features/dashboard/parents_dashboard.dart';
import 'parent_nav_bar.dart';
import 'parent_nav_controller.dart';

class ParentMainScreen extends StatefulWidget {
  const ParentMainScreen({super.key});

  @override
  State<ParentMainScreen> createState() => _ParentMainScreenState();
}

class _ParentMainScreenState extends State<ParentMainScreen> {
  final ParentNavController controller = ParentNavController();

  final List<Widget> screens = const [
    ParentDashboardScreen(),
    ParentAttendanceScreen(),
    ParentHomeworkScreen(),
    ParentMarksScreen(),
    ParentProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC), // background
          body: screens[controller.currentIndex],

          bottomNavigationBar: ParentNavBar(
            controller: controller,
            primaryColor: const Color(0xFF013FC2),
            secondaryColor: const Color(0xFF667EEA),
            surfaceColor: Colors.white,
            textSecondary: const Color(0xFF6B7280),
          ),
        );
      },
    );
  }
}
