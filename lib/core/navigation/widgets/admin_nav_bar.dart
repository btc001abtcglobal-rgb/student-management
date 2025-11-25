import 'package:flutter/material.dart';
import 'package:student_management/core/navigation/controllers/admin_nav_controller.dart';

class AdminNavBar extends StatelessWidget {
  final AdminNavController controller;

  final Color primaryColor = const Color(0xFF013FC2);
  final Color textSecondary = const Color(0xFF64748B);

  const AdminNavBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: controller.currentIndex,
      onTap: controller.changeIndex,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 8,
      selectedItemColor: primaryColor,
      unselectedItemColor: textSecondary,
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
      unselectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 12,
      ),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_customize_rounded),
          label: "Dashboard",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.group_rounded),
          label: "Students",
        ),
        BottomNavigationBarItem(
          icon: SizedBox.shrink(), // center AI FAB space
          label: "",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.school_rounded),
          label: "Teachers",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle_rounded),
          label: "Profile",
        ),
      ],
    );
  }
}
