import 'package:flutter/material.dart';
import 'admin_nav_controller.dart';
import 'admin_nav_bar.dart';
import 'package:student_management/features/dashboard/admin_dashboard.dart';
import 'package:student_management/features/academics/presentation/admin/students_screen.dart';
import 'package:student_management/features/academics/presentation/admin/teachers_screen.dart';
import 'package:student_management/features/auth/presentation/admin_profile_screen.dart';
import 'package:student_management/core/routes/app_routes.dart';

class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  final AdminNavController controller = AdminNavController();

  final List<Widget> screens = const [
    AdminDashboardScreen(),
    StudentsScreen(),
    TeachersScreen(),
    AdminProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          body:
              screens[controller
                  .screenIndex], // use screenIndex for correct screen
          bottomNavigationBar: AdminNavBar(controller: controller),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton: FloatingActionButton(
            heroTag: null, // prevents duplicate hero error
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.adminAI);
            },
            backgroundColor: const Color(0xFF013FC2),
            child: const Icon(Icons.smart_toy_rounded, color: Colors.white),
          ),
        );
      },
    );
  }
}
