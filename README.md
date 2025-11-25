# 🎓 Student Management System

A comprehensive Flutter-based School Management System designed to streamline educational administration,  facilitate communication between educators, students, and parents, and enhance the overall learning experience.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Project Architecture](#project-architecture)
- [Getting Started](#getting-started)
- [User Roles \u0026 Features](#user-roles--features)
- [Project Structure](#project-structure)
- [State Management](#state-management)
- [Routing](#routing)
- [Theme \u0026 Design System](#theme--design-system)
- [Testing](#testing)
- [Contributing](#contributing)

---

## 🌟 Overview

The Student Management System is a multi-role educational platform that provides specialized interfaces for:
- **Administrators** - Complete school management and oversight
- **Teachers** - Class management, attendance, and student communication
- **Students** - Academic tracking and task management
- **Parents** - Monitor child's progress and school activities

Built with Flutter for cross-platform compatibility (iOS, Android, Web, Desktop), this system offers a modern, intuitive user experience with a focus on performance and usability.

---

## ✨ Features

### 👨‍💼 Admin Features
- **Dashboard** - Comprehensive overview of school statistics and activities
- **Student Management** - Add, edit, view, and manage student records
- **Teacher Management** - Teacher profiles and assignment tracking
- **Academic Monitoring** - Track attendance, marks, and homework
- **AI Assistant** - Intelligent chatbot for administrative queries
- **Class \u0026 Section Management** - Organize students by classes and sections
- **Profile Management** - Update admin profile and settings

### 👨‍🏫 Teacher Features
- **Academic Dashboard** - Overview of assigned classes and subjects
- **Attendance Tracking** - Mark and manage student attendance
- **Student Communication** - Chat with parents and students
- **Profile Management** - Update teacher profile
- **Task Assignment** - Create and manage homework/assignments

### 👨‍🎓 Student Features
- **Personal Dashboard** - View academic performance and tasks
- **Academic Tracking** - Monitor grades, attendance, and homework
- **Profile Management** - Update student profile
- **Task Management** - View and complete assignments

### 👨‍👩‍👧 Parent Features
- **Child Monitoring** - Track child's academic progress
- **Attendance View** - Monitor child's attendance records
- **Marks Tracking** - View test scores and grades
- **Homework Monitoring** - Stay informed about assignments
- **Profile Management** - Update parent profile

---

## 🛠️ Technology Stack

### Core Framework
- **Flutter SDK** - `^3.9.2`
- **Dart** - `^3.9.2`

### State Management \u0026 Architecture
- **flutter_riverpod** - `^2.6.1` - Reactive state management
- **get_it** - `^8.0.2` - Dependency injection

### UI \u0026 Performance
- **table_calendar** - `^3.2.0` - Calendar widgets for attendance and scheduling
- **cached_network_image** - `^3.4.1` - Optimized image loading and caching
- **image_picker** - `^1.2.1` - Image selection for profiles
- **cupertino_icons** - `^1.0.8` - iOS-style icons

### Development Tools
- **flutter_test** - Testing framework
- **integration_test** - End-to-end testing
- **flutter_lints** - `^5.0.0` - Code quality and style enforcement

---

## 🏗️ Project Architecture

The application follows **Clean Architecture** principles with a feature-based modular structure:

```
lib/
├── core/                      # Core application infrastructure
│   ├── config/               # App configuration and constants
│   ├── di/                   # Dependency injection setup
│   ├── error/                # Error handling and failures
│   ├── navigation/           # Bottom navigation system
│   ├── network/              # API client and endpoints
│   ├── providers/            # Global Riverpod providers
│   ├── routes/               # App routing configuration
│   ├── theme/                # Theme, colors, and text styles
│   └── utils/                # Utilities and extensions
│
├── features/                 # Feature modules
│   ├── AI/                   # AI assistant feature
│   ├── academics/            # Academic management
│   ├── attendance/           # Attendance tracking
│   ├── auth/                 # Authentication flows
│   ├── chat/                 # Messaging system
│   ├── dashboard/            # Role-based dashboards
│   ├── homework/             # Homework management
│   ├── marks/                # Marks and grades
│   ├── student/              # Student management
│   ├── teacher/              # Teacher features
│   └── user/                 # User profile management
│
├── widgets/                  # Shared widget components
└── main.dart                 # Application entry point
```

### Feature Module Structure

Each feature follows a consistent structure:

```
feature/
├── data/
│   ├── models/              # Data models
│   └── services/            # Data services and repositories
├── presentation/
│   ├── screens/             # UI screens
│   └── widgets/             # Feature-specific widgets
└── providers/               # Feature-specific Riverpod providers
```

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK** - Version 3.9.2 or higher
- **Dart** - Version 3.9.2 or higher
- **IDE** - VS Code, Android Studio, or IntelliJ IDEA
- **Platform SDKs**:
  - Android: Android SDK (API 21+)
  - iOS: Xcode 12.0+
  - Web: Chrome browser
  - Desktop: Platform-specific requirements

### Installation

1. **Clone the repository**
   ```bash
   git clone \u003cyour-repository-url\u003e
   cd student_management
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   # For development
   flutter run
   
   # For specific platform
   flutter run -d chrome        # Web
   flutter run -d macos          # macOS
   flutter run -d android        # Android
   flutter run -d ios            # iOS
   ```

### Build for Production

```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release

# macOS
flutter build macos --release

# Windows
flutter build windows --release

# Linux
flutter build linux --release
```

---

## 👥 User Roles \u0026 Features

### Accessing Different Roles

The app uses role-based navigation with dedicated main screens for each user type:

- **Admin**: `/admin-main` - Full administrative access
- **Teacher**: Teacher navigation in admin main screen
- **Student**: `/student-dashboard` - Student-focused interface
- **Parent**: `/parent-main` - Parent monitoring interface

### Login Flow

1. **Role Selection** - Choose user role (Admin/Teacher/Student/Parent)
2. **Login Screen** - Enter credentials
3. **Forgot Password** - Password recovery via email
4. **OTP Verification** - Verify identity
5. **Reset Password** - Set new password
6. **Dashboard** - Role-specific home screen

---

## 📁 Project Structure

### Core Components

#### `/core/config`
- `app_env.dart` - Environment configuration
- `constants.dart` - App-wide constants

#### `/core/di`
- `injection.dart` - Dependency injection setup using GetIt

#### `/core/error`
- `error_handler.dart` - Centralized error handling
- `failures.dart` - Custom failure classes

#### `/core/navigation`
- Navigation controllers for each role (Admin, Teacher, Student, Parent)
- Custom navigation bars for each role
- Main screens with bottom navigation

#### `/core/network`
- `api_endpoints.dart` - API endpoint definitions
- `dio_client.dart` - HTTP client configuration

#### `/core/routes`
- `app_routes.dart` - Centralized routing with named routes

#### `/core/theme`
- `app_colors.dart` - Color palette
- `app_text_styles.dart` - Typography system
- `app_theme.dart` - Material Theme configuration
- `theme.dart` - Additional theme utilities

#### `/core/utils`
- `color_extensions.dart` - Color utility extensions
- `extensions.dart` - General Dart extensions
- `helpers.dart` - Helper functions
- `responsive.dart` - Responsive design utilities
- `validators.dart` - Form validation

---

## 🔄 State Management

The app uses **Riverpod** for state management, providing:

- **Reactive programming** - Automatic UI updates on state changes
- **Provider-based** - Dependency injection and state access
- **Testable** - Easy to test with mock providers
- **Type-safe** - Compile-time safety

### Navigation State Controllers

Located in `/core/navigation/controllers/`:

- `AdminNavController` - Admin bottom navigation state
- `TeacherNavController` - Teacher bottom navigation state
- `StudentNavController` - Student bottom navigation state
- `ParentNavController` - Parent bottom navigation state

These are registered as singletons in the dependency injection container.

---

## 🧭 Routing

### Route Configuration

The routing system uses named routes defined in `AppRoutes` class:

```dart
// Navigate to a screen
Navigator.pushNamed(context, AppRoutes.students);

// Navigate with arguments
Navigator.pushNamed(
  context, 
  AppRoutes.studentProfile,
  arguments: {
    'student': studentData,
    'className': 'Grade 10',
    'sectionName': 'A',
  },
);
```

### Available Routes

#### Authentication Routes
- `/login` - Login screen
- `/role-based` - Role selection
- `/forgot-password` - Password recovery
- `/otp` - OTP verification
- `/reset-password` - Password reset

#### Main Navigation Routes
- `/admin-main` - Admin dashboard
- `/parent-main` - Parent dashboard
- `/student-dashboard` - Student dashboard

#### Feature Routes
- `/students` - Student list
- `/teachers` - Teacher list
- `/attendance` - Attendance management
- `/admin-ai` - AI assistant
- And more...

---

## 🎨 Theme \u0026 Design System

### Color Palette

Located in `/core/theme/app_colors.dart`:

| Color | Hex Code | Usage |
|-------|----------|-------|
| Primary | `#013FC2` | Main brand color, buttons, links |
| Secondary | `#6366F1` | Accent elements |
| Background | `#F8FAFC` | App background |
| Surface | `#FFFFFF` | Cards, sheets |
| Text Primary | `#1E293B` | Main text |
| Text Secondary | `#64748B` | Supporting text |
| Success | `#10B981` | Success states |
| Warning | `#F59E0B` | Warning states |
| Error | `#EF4444` | Error states |

### Typography

The app uses **SF Pro** font family with Material 3 design system.

### Theme Configuration

```dart
// Light theme (default)
MaterialApp(
  theme: AppTheme.lightTheme,
  // ...
);

// Dark theme (planned for future)
MaterialApp(
  theme: AppTheme.darkTheme,
  // ...
);
```

### Design Principles

- **Material 3** - Modern Material Design components
- **Consistent Spacing** - 8pt grid system
- **Rounded Corners** - 12-16px border radius for modern look
- **Elevation** - Subtle shadows for depth
- **Responsive** - Adapts to different screen sizes

---

## 🧪 Testing

### Unit Tests
```bash
flutter test
```

### Integration Tests
```bash
flutter test integration_test
```

### Test Structure
```
test/
├── unit/              # Unit tests
├── widget/            # Widget tests
└── integration/       # Integration tests
```

---

## 📱 Features in Detail

### Student Management

**Location**: `/features/student/`

- **Data Model**: `student_model.dart`
  - Student information (name, class, section, roll number)
  - Parent details (name, phone, email)
  - Academic data (attendance, fees status)
  - Personal info (DOB, blood group, address)

- **Screens**:
  - `students_screen.dart` - List all students
  - `add_student_screen.dart` - Add new student
  - `student_profile_screen.dart` - Student details
  - `section_students_screen.dart` - View students by section
  - `student_academics_screen.dart` - Academic performance

### Academic Features

**Location**: `/features/academics/`

Organized by role:

- **Admin**:
  - `teachers_screen.dart` - Manage teachers
  - `add_teacher_screen.dart` - Add new teacher
  - `teacher_details_screen.dart` - Teacher profile
  - `attendance_screen.dart` - Attendance overview

- **Teacher**:
  - `teacher_academics_screen.dart` - Academic dashboard
  - `teacher_attendance_screen.dart` - Mark attendance

- **Parent**:
  - `parents_attendance_screen.dart` - View child's attendance
  - `parents_marks_screen.dart` - View child's marks
  - `parents_homeworks_screen.dart` - Monitor homework

- **Student**:
  - `student_task.dart` - Task management

### AI Assistant

**Location**: `/features/AI/`

- **AI Service**: `ai_service.dart` - AI integration
- **Message Model**: `admin_ai_message.dart` - Chat message structure
- **Screens**:
  - `admin_ai_screen.dart` - AI chat interface
  - `ai_settings_screen.dart` - Configure AI settings
  - `help_support_screen.dart` - Help and support

### Chat System

**Location**: `/features/chat/`

- `teacher_chat_list_screen.dart` - List of conversations
- `teacher_chat_screen.dart` - Chat interface

### Authentication

**Location**: `/features/auth/`

- **Login**: `login_screen.dart`
- **Role Selection**: `role_based_screen.dart`
- **Password Recovery**:
  - `forgot_password_screen.dart`
  - `otp_screen.dart`
  - `reset_password_screen.dart`
- **Profiles**:
  - `admin_profile_screen.dart`
  - `teacher_profile_screen.dart`
  - `teacher_edit_profile_screen.dart`
  - `student_profile.dart`
  - `parent_profile.dart`

### Dashboard

**Location**: `/features/dashboard/`

Role-specific dashboards:
- `admin_dashboard.dart` - Admin overview
- `teacher.dashbaord.dart` - Teacher dashboard
- `student_dashboard_screen.dart` - Student home
- `parents_dashboard.dart` - Parent monitoring

Widgets:
- `ai_chat_dialog.dart` - Quick AI chat access

---

## 🔧 Configuration

### Dependency Injection Setup

Located in `/core/di/injection.dart`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize DI
  await setupDependencyInjection();
  
  runApp(const ProviderScope(child: MyApp()));
}
```

### Adding New Dependencies

1. Register in `injection.dart`
2. Use GetIt for retrieval:
   ```dart
   final controller = getIt\u003cAdminNavController\u003e();
   ```

---

## 📊 Data Models

### Student Model
```dart
class Student {
  final String id;
  final String name;
  final String className;
  final String section;
  final String rollNo;
  final String attendance;
  final String feesStatus;
  final String parentName;
  final String phone;
  final String email;
  final String address;
  final DateTime dob;
  final DateTime joinDate;
  final String bloodGroup;
  final String status;
}
```

### Class Section Model
```dart
class ClassSection {
  final String name;
  final int studentCount;
  final String teacherName;
}
```

### Class Distribution Model
```dart
class ClassDistribution {
  final String className;
  final int totalStudents;
  final int totalSections;
}
```

---

## 🤝 Contributing

### Code Style

- Follow the [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Use `flutter_lints` for code quality
- Run `flutter analyze` before committing

### Workflow

1. Create a feature branch
2. Implement changes
3. Add tests
4. Run linter: `flutter analyze`
5. Run tests: `flutter test`
6. Submit pull request

---

## 📄 License

[Add your license information here]

---

## 📞 Support

For support and questions:
- Create an issue in the repository
- Contact the development team

---

## 🗺️ Roadmap

### Planned Features
- [ ] Dark mode support
- [ ] Push notifications
- [ ] Offline mode with local database
- [ ] Advanced analytics and reporting
- [ ] Multi-language support
- [ ] Parent-teacher messaging
- [ ] Fee payment integration
- [ ] Library management
- [ ] Transport tracking
- [ ] Exam scheduling
- [ ] Result generation

---

## 📚 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Material Design 3](https://m3.material.io/)
- [GetIt Package](https://pub.dev/packages/get_it)

---

**Built with ❤️ using Flutter**
