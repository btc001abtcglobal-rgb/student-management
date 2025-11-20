import 'package:flutter/material.dart';
import 'package:student_management/features/academics/parents_attendance_screen.dart';
import 'package:student_management/features/academics/student_%20academics_screen.dart';
import 'package:student_management/features/academics/teacher_academics_screen.dart';
import 'package:student_management/features/academics/teacher_attendance_screen.dart';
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
    // AttendanceScreen(),
    // HomeworkScreen(),
    // MarksScreen(),
    ParentAttendanceScreen(),
    TeacherAttendanceScreen(),
    TeacherAcademicsScreen(),
    ParentProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          body: screens[controller.currentIndex], // 🔥 Shows correct screen
          bottomNavigationBar: ParentNavBar(
            controller: controller,
            primaryColor: Colors.blue,
            secondaryColor: Colors.lightBlue,
            surfaceColor: Colors.white,
            textSecondary: Colors.grey,
          ),
        );
      },
    );
  }
}
