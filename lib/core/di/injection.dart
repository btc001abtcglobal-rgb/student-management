import 'package:get_it/get_it.dart';
import 'package:student_management/core/navigation/controllers/admin_nav_controller.dart';
import 'package:student_management/core/navigation/controllers/teacher_nav_controller.dart';
import 'package:student_management/core/navigation/controllers/student_nav_controller.dart';
import 'package:student_management/core/navigation/controllers/parent_nav_controller.dart';

/// Global service locator instance
final getIt = GetIt.instance;

/// Initialize and configure dependency injection
///
/// This function sets up all services, repositories, and controllers
/// that will be injected throughout the application.
///
/// Call this before runApp() in main.dart:
/// ```dart
/// await setupDependencyInjection();
/// ```
Future<void> setupDependencyInjection() async {
  // Register Navigation Controllers as singletons
  // These manage bottom navigation state for each user role
  getIt.registerLazySingleton<AdminNavController>(() => AdminNavController());
  getIt.registerLazySingleton<TeacherNavController>(
    () => TeacherNavController(),
  );
  getIt.registerLazySingleton<StudentNavController>(
    () => StudentNavController(),
  );
  getIt.registerLazySingleton<ParentNavController>(() => ParentNavController());

  // TODO: Register API clients when implemented
  // getIt.registerLazySingleton<ApiClient>(() => ApiClient());

  // TODO: Register repositories when implemented
  // getIt.registerLazySingleton<AuthRepository>(() => AuthRepository(getIt()));
  // getIt.registerLazySingleton<StudentRepository>(() => StudentRepository(getIt()));

  // TODO: Register services when implemented
  // getIt.registerLazySingleton<AuthService>(() => AuthService(getIt()));
}

/// Reset all registered dependencies
/// Useful for testing
void resetDependencyInjection() {
  getIt.reset();
}
