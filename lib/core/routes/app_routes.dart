import 'package:flutter/material.dart';
import 'package:student_management/features/AI/presentation/screens/admin_ai_screen.dart';
import 'package:student_management/features/academics/presentation/admin/add_student_screen.dart';
import 'package:student_management/features/academics/presentation/admin/attendance_screen.dart';
import 'package:student_management/features/academics/presentation/admin/section_students_screen.dart';
import 'package:student_management/features/academics/presentation/admin/student_profile_screen.dart';
import 'package:student_management/features/academics/presentation/admin/students_screen.dart';
import 'package:student_management/features/academics/presentation/admin/teachers_screen.dart';
import 'package:student_management/features/academics/presentation/parent/parents_attendance_screen.dart';
import 'package:student_management/features/academics/presentation/parent/parents_homeworks_screen.dart';
import 'package:student_management/features/academics/presentation/parent/parents_marks_screen.dart';
import 'package:student_management/features/academics/presentation/student/student_academics_screen.dart';
import 'package:student_management/features/academics/presentation/teacher/teacher_academics_screen.dart';
import 'package:student_management/features/academics/presentation/teacher/teacher_attendance_screen.dart';
import 'package:student_management/features/auth/presentation/admin_profile_screen.dart';
import 'package:student_management/features/auth/presentation/forgot_password_screen.dart';
import 'package:student_management/features/auth/presentation/login_screen.dart';
import 'package:student_management/features/auth/presentation/otp_screen.dart';
import 'package:student_management/features/auth/presentation/reset_password_screen.dart';
import 'package:student_management/features/auth/presentation/role_based_screen.dart';
import 'package:student_management/features/auth/presentation/teacher_edit_profile_screen.dart';
import 'package:student_management/features/auth/presentation/teacher_profile_screen.dart';
import 'package:student_management/features/chat/teacher_chat_list_screen.dart';
import 'package:student_management/features/chat/teacher_chat_screen.dart';
import 'package:student_management/features/dashboard/student_dashboard_screen.dart';
import 'package:student_management/features/navigation/admin/admin_main_screen.dart';
import 'package:student_management/features/navigation/parent/parent_main_screen.dart';

class AppRoutes {
  // Core & Auth Routes
  static const String initial = '/';
  static const String login = '/login';
  static const String roleBased = '/role-based';
  static const String forgotPassword = '/forgot-password';
  static const String otp = '/otp';
  static const String resetPassword = '/reset-password';

  // Main Navigation Routes
  static const String adminMain = '/admin-main';
  static const String parentMain = '/parent-main';
  static const String studentDashboard = '/student-dashboard';

  // Profile Routes
  static const String adminProfile = '/admin-profile';
  static const String teacherProfile = '/teacher-profile';
  static const String teacherEditProfile = '/teacher-edit-profile';

  // Academics & Features
  static const String adminAI = '/admin-ai';
  static const String addStudent = '/add-student';
  static const String students = '/students';
  static const String teachers = '/teachers';
  static const String attendance = '/attendance';
  static const String sectionStudents = '/section-students';
  static const String studentProfile = '/student-profile';

  // Teacher Features
  static const String teacherAcademics = '/teacher-academics';
  static const String teacherAttendance = '/teacher-attendance';
  static const String teacherChatList = '/teacher-chat-list';
  static const String teacherChat = '/teacher-chat';

  // Student Features
  static const String studentAcademics = '/student-academics';

  // Parent Features
  static const String parentAttendance = '/parent-attendance';
  static const String parentHomeworks = '/parent-homeworks';
  static const String parentMarks = '/parent-marks';

  /// Returns a map of routes to their respective widget builders.
  /// Use this for simple routes that don't require arguments.
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      initial: (context) => const AdminMainScreen(),
      login: (context) => const LoginScreen(),
      roleBased: (context) => const RoleSelectionScreen(),
      forgotPassword: (context) => const ForgotPasswordScreen(),
      adminMain: (context) => const AdminMainScreen(),
      parentMain: (context) => const ParentMainScreen(),
      studentDashboard: (context) => const StudentDashboardScreen(),
      adminProfile: (context) => const AdminProfileScreen(),
      teacherProfile: (context) => const TeacherProfileScreen(),
      teacherEditProfile: (context) => const TeacherEditProfileScreen(),
      adminAI: (context) => const AdminAIScreen(),
      addStudent: (context) => const AddStudentScreen(),
      students: (context) => const StudentsScreen(),
      teachers: (context) => const TeachersScreen(),
      attendance: (context) => const AttendanceScreen(),
      teacherAcademics: (context) => const TeacherAcademicsScreen(),
      teacherAttendance: (context) => const TeacherAttendanceScreen(),
      teacherChatList: (context) => const TeacherChatListScreen(),
      studentAcademics: (context) => const AcademicsScreen(),
      parentAttendance: (context) => const ParentAttendanceScreen(),
      parentHomeworks: (context) => const ParentHomeworkScreen(),
      parentMarks: (context) => const ParentMarksScreen(),
    };
  }

  /// Handles navigation for routes that require arguments.
  /// Use this in `MaterialApp.onGenerateRoute`.
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case otp:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args != null &&
            args.containsKey('email') &&
            args.containsKey('onBackToEmail')) {
          return MaterialPageRoute(
            builder: (_) => OtpScreen(
              email: args['email'] as String,
              onBackToEmail: args['onBackToEmail'] as VoidCallback,
            ),
            settings: settings,
          );
        }
        return _errorRoute();

      case resetPassword:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args != null &&
            args.containsKey('email') &&
            args.containsKey('otp')) {
          return MaterialPageRoute(
            builder: (_) => ResetPasswordScreen(
              email: args['email'] as String,
              otp: args['otp'] as String,
            ),
            settings: settings,
          );
        }
        return _errorRoute();

      case teacherChat:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args != null) {
          return MaterialPageRoute(
            builder: (_) => TeacherChatScreen(chatData: args),
            settings: settings,
          );
        }
        return _errorRoute();

      case studentProfile:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args != null &&
            args.containsKey('student') &&
            args.containsKey('className') &&
            args.containsKey('sectionName')) {
          return MaterialPageRoute(
            builder: (_) => StudentProfileScreen(
              student: args['student'] as Map<String, dynamic>,
              className: args['className'] as String,
              sectionName: args['sectionName'] as String,
            ),
            settings: settings,
          );
        }
        return _errorRoute();

      case sectionStudents:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args != null &&
            args.containsKey('className') &&
            args.containsKey('sectionName') &&
            args.containsKey('students')) {
          return MaterialPageRoute(
            builder: (_) => SectionStudentsScreen(
              className: args['className'] as String,
              sectionName: args['sectionName'] as String,
              students: args['students'] as List<Map<String, dynamic>>,
            ),
            settings: settings,
          );
        }
        return _errorRoute();

      default:
        return null;
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Route not found or invalid arguments')),
      ),
    );
  }
}
