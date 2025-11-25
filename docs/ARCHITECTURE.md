# Architecture Documentation

## Overview

The Student Management System follows **Clean Architecture** principles with a **feature-based modular structure**. This approach ensures:
- **Separation of Concerns** - Clear boundaries between layers
- **Testability** - Easy to unit test and mock dependencies
- **Scalability** - Simple to add new features
- **Maintainability** - Organized and predictable code structure

---

## Architectural Layers

### 1. Presentation Layer
**Location**: `features/*/presentation/`

Responsible for UI and user interactions.

**Components**:
- **Screens** - Full-page UI components
- **Widgets** - Reusable UI components
- **Controllers** - UI state management (using Riverpod)

**Example**:
```
features/student/presentation/
├── screens/
│   ├── students_screen.dart
│   ├── add_student_screen.dart
│   └── student_profile_screen.dart
└── widgets/
    └── student_components.dart
```

### 2. Data Layer
**Location**: `features/*/data/`

Handles data operations and external dependencies.

**Components**:
- **Models** - Data structures and serialization
- **Services** - API calls and data sources
- **Repositories** - Data access abstraction (planned)

**Example**:
```
features/student/data/
├── models/
│   └── student_model.dart
└── services/
    └── student_service.dart
```

### 3. Core Layer
**Location**: `core/`

Shared infrastructure used across features.

**Components**:
- **Config** - App configuration
- **DI** - Dependency injection
- **Error** - Error handling
- **Navigation** - Navigation system
- **Network** - HTTP client
- **Routes** - Route definitions
- **Theme** - UI theme
- **Utils** - Helper utilities

---

## Design Patterns

### 1. Dependency Injection (DI)

**Tool**: `get_it` package

**Setup**: `/core/di/injection.dart`

```dart
// Registering singletons
getIt.registerLazySingleton\u003cAdminNavController\u003e(
  () =\u003e AdminNavController()
);

// Using dependencies
final controller = getIt\u003cAdminNavController\u003e();
```

**Benefits**:
- Loose coupling
- Easy testing with mocks
- Centralized dependency management

### 2. State Management

**Tool**: `flutter_riverpod`

**Pattern**: Provider-based reactive state management

**Example**:
```dart
// Provider definition
final studentListProvider = StateNotifierProvider\u003c..., ...\u003e(...);

// Using provider in UI
class StudentsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final students = ref.watch(studentListProvider);
    // ...
  }
}
```

**Benefits**:
- Automatic UI updates
- Type-safe
- Compile-time dependency checking

### 3. Navigation Pattern

**Pattern**: Named Routes with Dependency Injection

**Implementation**:
- Centralized routes in `AppRoutes` class
- Role-based navigation controllers
- Custom bottom navigation bars per role

**Navigation Controllers**:
```
core/navigation/controllers/
├── admin_nav_controller.dart
├── teacher_nav_controller.dart
├── student_nav_controller.dart
└── parent_nav_controller.dart
```

Each controller manages:
- Current tab index
- Tab change logic
- State persistence

---

## Feature Module Structure

Each feature follows this structure:

```
feature_name/
├── data/
│   ├── models/              # Data models
│   │   └── model_name.dart
│   └── services/            # API services
│       └── service_name.dart
│
├── presentation/
│   ├── screens/             # Full screens
│   │   └── screen_name.dart
│   └── widgets/             # Reusable widgets
│       └── widget_name.dart
│
└── providers/               # Riverpod providers
    └── provider_name.dart
```

### Example: Student Feature

```
student/
├── data/
│   └── models/
│       └── student_model.dart     # Student, ClassSection, ClassDistribution
│
└── presentation/
    ├── screens/
    │   ├── students_screen.dart          # List all students
    │   ├── add_student_screen.dart       # Add new student
    │   ├── student_profile_screen.dart   # Student details
    │   ├── section_students_screen.dart  # Students by section
    │   └── student_academics_screen.dart # Academic performance
    └── widgets/
        └── student_components.dart       # Reusable student widgets
```

---

## Data Flow

### Standard Data Flow

```
User Interaction
    ↓
Presentation Layer (Screen/Widget)
    ↓
State Management (Riverpod Provider)
    ↓
Service Layer (API calls)
    ↓
Data Layer (Models)
    ↓
Backend API / Local Storage
```

### Reverse Flow (Data to UI)

```
Backend API / Local Storage
    ↓
Service Layer (Parse response)
    ↓
Data Models (Deserialize)
    ↓
State Management (Update state)
    ↓
Presentation Layer (UI rebuild)
    ↓
User sees update
```

---

## Navigation Architecture

### Role-Based Navigation

Each user role has a dedicated navigation system:

#### Admin Navigation
- **Main Screen**: `AdminMainScreen`
- **Controller**: `AdminNavController`
- **Bottom Nav**: `AdminNavBar`
- **Tabs**:
  1. Dashboard
  2. Students
  3. AI Assistant
  4. Profile

#### Teacher Navigation
- **Controller**: `TeacherNavController`
- **Bottom Nav**: `TeacherNavBar`
- **Tabs**:
  1. Dashboard
  2. Academics
  3. Chat
  4. Profile

#### Student Navigation
- **Main Screen**: `StudentDashboardScreen`
- **Controller**: `StudentNavController`
- **Bottom Nav**: `StudentNavBar`
- **Tabs**:
  1. Dashboard
  2. Academics
  3. Tasks
  4. Profile

#### Parent Navigation
- **Main Screen**: `ParentMainScreen`
- **Controller**: `ParentNavController`
- **Bottom Nav**: `ParentNavBar`
- **Tabs**:
  1. Dashboard
  2. Attendance
  3. Marks
  4. Profile

### Navigation Flow

```dart
// 1. User selects role
Navigator.pushNamed(context, AppRoutes.roleBased);

// 2. Login screen
Navigator.pushNamed(context, AppRoutes.login);

// 3. Role-specific main screen
Navigator.pushNamed(context, AppRoutes.adminMain);  // Admin
Navigator.pushNamed(context, AppRoutes.parentMain); // Parent
Navigator.pushNamed(context, AppRoutes.studentDashboard); // Student

// 4. Bottom navigation handles tab switching
controller.changeTab(index);
```

---

## Routing System

### Route Definition

**File**: `/core/routes/app_routes.dart`

```dart
class AppRoutes {
  // Route constants
  static const String students = '/students';
  
  // Simple routes
  static Map\u003cString, WidgetBuilder\u003e getRoutes() {
    return {
      students: (context) =\u003e const StudentsScreen(),
      // ...
    };
  }
  
  // Complex routes with arguments
  static Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case studentProfile:
        final args = settings.arguments as Map\u003cString, dynamic\u003e;
        return MaterialPageRoute(
          builder: (_) =\u003e StudentProfileScreen(
            student: args['student'],
            className: args['className'],
            sectionName: args['sectionName'],
          ),
        );
      // ...
    }
  }
}
```

### Route Categories

1. **Auth Routes** - Login, signup, password recovery
2. **Main Routes** - Role-based dashboards
3. **Feature Routes** - Specific features (students, teachers, etc.)
4. **Profile Routes** - User profile screens

---

## State Management Architecture

### Riverpod Providers

**Types of Providers**:

1. **StateProvider** - Simple state
   ```dart
   final counterProvider = StateProvider\u003cint\u003e((ref) =\u003e 0);
   ```

2. **StateNotifierProvider** - Complex state with logic
   ```dart
   final studentProvider = StateNotifierProvider\u003c
     StudentNotifier, 
     List\u003cStudent\u003e
   \u003e((ref) =\u003e StudentNotifier());
   ```

3. **FutureProvider** - Async data
   ```dart
   final studentsProvider = FutureProvider\u003cList\u003cStudent\u003e\u003e((ref) async {
     return fetchStudents();
   });
   ```

### Navigation State

Navigation controllers use **ChangeNotifier**:

```dart
class AdminNavController extends ChangeNotifier {
  int _currentIndex = 0;
  
  int get currentIndex =\u003e _currentIndex;
  
  void changeTab(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}
```

Registered as singletons:
```dart
getIt.registerLazySingleton\u003cAdminNavController\u003e(
  () =\u003e AdminNavController()
);
```

---

## Error Handling

### Error Structure

**Location**: `/core/error/`

**Components**:
- `failures.dart` - Custom failure classes
- `error_handler.dart` - Centralized error handling

**Pattern**:
```dart
// Define failures
abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure(super.message);
}

// Use in services
Future\u003cEither\u003cFailure, Student\u003e\u003e getStudent(String id) async {
  try {
    final student = await api.fetchStudent(id);
    return Right(student);
  } catch (e) {
    return Left(ServerFailure(e.toString()));
  }
}
```

---

## Network Architecture

### HTTP Client

**Tool**: Dio (planned)

**Location**: `/core/network/`

**Components**:
- `dio_client.dart` - Configured Dio instance
- `api_endpoints.dart` - API endpoint constants

**Configuration**:
```dart
class DioClient {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
    ),
  );
  
  // Interceptors for logging, auth, etc.
  void setupInterceptors() {
    _dio.interceptors.add(LogInterceptor());
  }
}
```

---

## Theme Architecture

### Theme System

**Location**: `/core/theme/`

**Components**:
- `app_colors.dart` - Color palette
- `app_text_styles.dart` - Typography
- `app_theme.dart` - Theme configuration
- `theme.dart` - Additional utilities

### Color System

Centralized colors for consistency:
```dart
class AppColors {
  static const primary = Color(0xFF013FC2);
  static const secondary = Color(0xFF6366F1);
  static const success = Color(0xFF10B981);
  // ...
}
```

Usage:
```dart
Container(
  color: AppColors.primary,
  // ...
)
```

### Material 3 Integration

```dart
ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
  ),
  // ...
)
```

---

## Utilities

### Extensions

**Location**: `/core/utils/extensions.dart`

Extend Dart/Flutter classes:
```dart
extension StringExtensions on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
```

### Validators

**Location**: `/core/utils/validators.dart`

Form validation:
```dart
class Validators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    // ...
  }
}
```

### Responsive Utilities

**Location**: `/core/utils/responsive.dart`

Handle different screen sizes:
```dart
class Responsive {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width \u003c 600;
  }
  
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width \u003e= 600 \u0026\u0026
           MediaQuery.of(context).size.width \u003c 1200;
  }
}
```

---

## Testing Architecture

### Test Structure

```
test/
├── unit/              # Unit tests
│   ├── models/
│   └── services/
├── widget/            # Widget tests
│   └── screens/
└── integration/       # Integration tests
    └── flows/
```

### Testing Strategy

1. **Unit Tests** - Test business logic
2. **Widget Tests** - Test UI components
3. **Integration Tests** - Test complete flows

### Example Unit Test

```dart
void main() {
  group('Student Model', () {
    test('should create from map', () {
      final map = {'name': 'John', 'class': '10'};
      final student = Student.fromMap(map);
      
      expect(student.name, 'John');
      expect(student.className, '10');
    });
  });
}
```

---

## Best Practices

### 1. Code Organization
- Keep features independent
- Use barrel files for exports
- Follow consistent naming

### 2. State Management
- Keep providers focused
- Avoid global state when possible
- Use const constructors

### 3. Navigation
- Use named routes
- Validate route arguments
- Handle navigation errors

### 4. Error Handling
- Always handle errors
- Provide user-friendly messages
- Log errors for debugging

### 5. Performance
- Use const constructors
- Cache network images
- Lazy load data
- Implement pagination

---

## Future Enhancements

### Planned Improvements

1. **Backend Integration**
   - Complete API service implementation
   - Add authentication layer
   - Implement real-time updates

2. **Offline Support**
   - Local database (Hive/SQLite)
   - Sync mechanism
   - Offline-first architecture

3. **Advanced Features**
   - Push notifications
   - Analytics integration
   - Advanced search/filters
   - Export functionality

4. **Code Quality**
   - Increase test coverage
   - Add E2E tests
   - Implement CI/CD

---

## Conclusion

The architecture is designed to be:
- **Scalable** - Easy to add features
- **Maintainable** - Clear structure
- **Testable** - Isolated components
- **Performant** - Optimized data flow

Follow these patterns when adding new features to maintain consistency and quality.
