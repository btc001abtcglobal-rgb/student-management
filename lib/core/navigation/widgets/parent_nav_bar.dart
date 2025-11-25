import 'package:flutter/material.dart';
import 'package:student_management/core/navigation/controllers/parent_nav_controller.dart';

class ParentNavBar extends StatelessWidget {
  final ParentNavController controller;
  final Color primaryColor;
  final Color secondaryColor;
  final Color surfaceColor;
  final Color textSecondary;

  const ParentNavBar({
    super.key,
    required this.controller,
    required this.primaryColor,
    required this.secondaryColor,
    required this.surfaceColor,
    required this.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                Icons.home_rounded,
                'Home',
                0,
                controller.currentIndex == 0,
              ),
              _buildNavItem(
                Icons.calendar_today_rounded,
                'Attendance',
                1,
                controller.currentIndex == 1,
              ),
              _buildNavItem(
                Icons.assignment_rounded,
                'Homework',
                2,
                controller.currentIndex == 2,
              ),
              _buildNavItem(
                Icons.grade_rounded,
                'Marks',
                3,
                controller.currentIndex == 3,
              ),
              _buildNavItem(
                Icons.person_rounded,
                'Profile',
                4,
                controller.currentIndex == 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, bool isActive) {
    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: isActive
                ? BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryColor, secondaryColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  )
                : null,
            child: Icon(
              icon,
              color: isActive ? Colors.white : textSecondary,
              size: 22,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isActive ? primaryColor : textSecondary,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
