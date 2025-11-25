import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_management/core/providers/navigation_providers.dart';
import 'package:student_management/core/navigation/widgets/admin_nav_bar.dart';
import 'package:student_management/features/dashboard/admin_dashboard.dart';
import 'package:student_management/features/academics/presentation/admin/teachers_screen.dart';
import 'package:student_management/features/auth/presentation/admin_profile_screen.dart';
import 'package:student_management/core/routes/app_routes.dart';
import 'package:student_management/features/student/presentation/screens/students_screen.dart';

class AdminMainScreen extends ConsumerWidget {
  const AdminMainScreen({super.key});

  static const List<Widget> screens = [
    AdminDashboardScreen(),
    StudentsScreen(),
    TeachersScreen(),
    AdminProfileScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(adminNavProvider);

    return Scaffold(
      body:
          screens[controller.screenIndex], // use screenIndex for correct screen
      bottomNavigationBar: AdminNavBar(controller: controller),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        heroTag: null, // prevents duplicate hero error
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.adminAI);
        },
        backgroundColor: const Color(0xFF013FC2),
        child: const Icon(Icons.smart_toy_rounded, color: Colors.white),
      ),
    );
  }
}
