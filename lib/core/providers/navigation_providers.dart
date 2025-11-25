import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_management/core/navigation/controllers/admin_nav_controller.dart';
import 'package:student_management/core/navigation/controllers/teacher_nav_controller.dart';
import 'package:student_management/core/navigation/controllers/student_nav_controller.dart';
import 'package:student_management/core/navigation/controllers/parent_nav_controller.dart';

/// Provider for Admin navigation state
///
/// Manages bottom navigation bar state for admin users.
/// Use with `ref.watch(adminNavProvider)` to listen to changes.
final adminNavProvider = ChangeNotifierProvider<AdminNavController>(
  (ref) => AdminNavController(),
);

/// Provider for Teacher navigation state
///
/// Manages bottom navigation bar state for teacher users.
/// Use with `ref.watch(teacherNavProvider)` to listen to changes.
final teacherNavProvider = ChangeNotifierProvider<TeacherNavController>(
  (ref) => TeacherNavController(),
);

/// Provider for Student navigation state
///
/// Manages bottom navigation bar state for student users.
/// Use with `ref.watch(studentNavProvider)` to listen to changes.
final studentNavProvider = ChangeNotifierProvider<StudentNavController>(
  (ref) => StudentNavController(),
);

/// Provider for Parent navigation state
///
/// Manages bottom navigation bar state for parent users.
/// Use with `ref.watch(parentNavProvider)` to listen to changes.
final parentNavProvider = ChangeNotifierProvider<ParentNavController>(
  (ref) => ParentNavController(),
);
