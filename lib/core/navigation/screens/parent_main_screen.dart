import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_management/core/providers/navigation_providers.dart';
import 'package:student_management/features/academics/presentation/parent/parents_attendance_screen.dart';
import 'package:student_management/features/academics/presentation/parent/parents_homeworks_screen.dart';
import 'package:student_management/features/academics/presentation/parent/parents_marks_screen.dart';
import 'package:student_management/features/auth/presentation/parent_profile.dart';
import 'package:student_management/features/dashboard/parents_dashboard.dart';
import 'package:student_management/core/navigation/widgets/parent_nav_bar.dart';

class ParentMainScreen extends ConsumerWidget {
  const ParentMainScreen({super.key});

  static const List<Widget> screens = [
    ParentDashboardScreen(),
    ParentAttendanceScreen(),
    ParentHomeworkScreen(),
    ParentMarksScreen(),
    ParentProfileScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(parentNavProvider);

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
  }
}
