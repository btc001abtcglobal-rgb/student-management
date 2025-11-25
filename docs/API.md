# API \u0026 Services Documentation

## Overview

This document describes the data models, services, and API integration patterns used in the Student Management System.

---

## Data Models

### Student Model

**Location**: `/features/student/data/models/student_model.dart`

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

**Properties**:

| Property | Type | Description |
|----------|------|-------------|
| `id` | String | Unique student identifier |
| `name` | String | Full name of student |
| `className` | String | Class/grade (e.g., "Grade 10") |
| `section` | String | Section (e.g., "A", "B") |
| `rollNo` | String | Roll number |
| `attendance` | String | Attendance percentage |
| `feesStatus` | String | Fee payment status ("paid", "pending") |
| `parentName` | String | Guardian's full name |
| `phone` | String | Contact phone number |
| `email` | String | Student/parent email |
| `address` | String | Residential address |
| `dob` | DateTime | Date of birth |
| `joinDate` | DateTime | School joining date |
| `bloodGroup` | String | Blood group (e.g., "O+") |
| `status` | String | Student status ("active", "inactive") |

**Serialization**:
```dart
// From JSON
final student = Student.fromMap(jsonData);

// Manual construction
final student = Student(
  id: '123',
  name: 'John Doe',
  className: 'Grade 10',
  section: 'A',
  // ...
);
```

---

### ClassSection Model

**Location**: `/features/student/data/models/student_model.dart`

```dart
class ClassSection {
  final String name;           // e.g., "10A"
  final int studentCount;      // Number of students
  final String teacherName;    // Class teacher name
}
```

**Helper Methods**:
- `classNumber` - Extracts class number (e.g., "10" from "10A")
- `sectionLetter` - Extracts section letter (e.g., "A" from "10A")

---

### ClassDistribution Model

**Location**: `/features/student/data/models/student_model.dart`

```dart
class ClassDistribution {
  final String className;      // Class name (e.g., "Grade 10")
  final int totalStudents;     // Total students in class
  final int totalSections;     // Number of sections
}
```

---

### AI Message Model

**Location**: `/features/AI/data/models/admin_ai_message.dart`

```dart
class AdminAIMessage {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
}
```

**Properties**:
- `id` - Unique message identifier
- `content` - Message text
- `isUser` - `true` if sent by user, `false` if AI response
- `timestamp` - When message was sent

---

## Services

### AI Service

**Location**: `/features/AI/data/services/ai_service.dart`

**Purpose**: Handle AI chatbot interactions

**Methods**:
```dart
class AIService {
  // Send message to AI and get response
  Future\u003cString\u003e sendMessage(String message);
  
  // Get chat history
  Future\u003cList\u003cAdminAIMessage\u003e\u003e getChatHistory();
  
  // Clear chat history
  Future\u003cvoid\u003e clearHistory();
}
```

**Integration**:
```dart
final aiService = AIService();

// Send message
final response = await aiService.sendMessage('What is the attendance today?');

// Get history
final messages = await aiService.getChatHistory();
```

---

## API Architecture (Planned)

### API Client

**Location**: `/core/network/dio_client.dart`

**Configuration**:
```dart
class DioClient {
  final Dio _dio;
  
  DioClient({required String baseUrl}) {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
    
    _setupInterceptors();
  }
  
  void _setupInterceptors() {
    _dio.interceptors.add(LogInterceptor(
      request: true,
      response: true,
      error: true,
    ));
    
    _dio.interceptors.add(AuthInterceptor());
  }
}
```

---

### API Endpoints

**Location**: `/core/network/api_endpoints.dart`

```dart
class ApiEndpoints {
  // Base
  static const String baseUrl = 'https://api.yourschool.com/v1';
  
  // Auth
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String verifyOtp = '/auth/verify-otp';
  
  // Students
  static const String students = '/students';
  static String studentById(String id) =\u003e '/students/$id';
  static const String addStudent = '/students';
  static String updateStudent(String id) =\u003e '/students/$id';
  static String deleteStudent(String id) =\u003e '/students/$id';
  
  // Teachers
  static const String teachers = '/teachers';
  static String teacherById(String id) =\u003e '/teachers/$id';
  static const String addTeacher = '/teachers';
  
  // Attendance
  static const String attendance = '/attendance';
  static String attendanceByClass(String classId) =\u003e '/attendance/class/$classId';
  static const String markAttendance = '/attendance/mark';
  
  // Marks
  static const String marks = '/marks';
  static String marksByStudent(String studentId) =\u003e '/marks/student/$studentId';
  static const String addMarks = '/marks';
  
  // Homework
  static const String homework = '/homework';
  static String homeworkByClass(String classId) =\u003e '/homework/class/$classId';
  static const String addHomework = '/homework';
  
  // AI
  static const String aiChat = '/ai/chat';
  static const String aiHistory = '/ai/history';
}
```

---

## Service Layer Architecture

### Base Service

```dart
abstract class BaseService {
  final DioClient client;
  
  BaseService(this.client);
  
  Future\u003cT\u003e handleResponse\u003cT\u003e(
    Future\u003cResponse\u003e Function() request,
    T Function(Map\u003cString, dynamic\u003e) parser,
  ) async {
    try {
      final response = await request();
      if (response.statusCode == 200) {
        return parser(response.data);
      } else {
        throw ServerException(response.statusMessage ?? 'Unknown error');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
  
  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return NetworkException('Connection timeout');
      case DioExceptionType.receiveTimeout:
        return NetworkException('Receive timeout');
      case DioExceptionType.badResponse:
        return ServerException('Server error: ${e.response?.statusCode}');
      default:
        return NetworkException('Network error');
    }
  }
}
```

---

### Student Service (Example)

```dart
class StudentService extends BaseService {
  StudentService(super.client);
  
  // Get all students
  Future\u003cList\u003cStudent\u003e\u003e getStudents() async {
    return handleResponse(
      () =\u003e client.get(ApiEndpoints.students),
      (data) =\u003e (data['students'] as List)
          .map((json) =\u003e Student.fromMap(json))
          .toList(),
    );
  }
  
  // Get student by ID
  Future\u003cStudent\u003e getStudentById(String id) async {
    return handleResponse(
      () =\u003e client.get(ApiEndpoints.studentById(id)),
      (data) =\u003e Student.fromMap(data['student']),
    );
  }
  
  // Add student
  Future\u003cStudent\u003e addStudent(Student student) async {
    return handleResponse(
      () =\u003e client.post(
        ApiEndpoints.addStudent,
        data: student.toMap(),
      ),
      (data) =\u003e Student.fromMap(data['student']),
    );
  }
  
  // Update student
  Future\u003cStudent\u003e updateStudent(String id, Student student) async {
    return handleResponse(
      () =\u003e client.put(
        ApiEndpoints.updateStudent(id),
        data: student.toMap(),
      ),
      (data) =\u003e Student.fromMap(data['student']),
    );
  }
  
  // Delete student
  Future\u003cvoid\u003e deleteStudent(String id) async {
    await client.delete(ApiEndpoints.deleteStudent(id));
  }
  
  // Get students by class
  Future\u003cList\u003cStudent\u003e\u003e getStudentsByClass(String className) async {
    return handleResponse(
      () =\u003e client.get(
        ApiEndpoints.students,
        queryParameters: {'class': className},
      ),
      (data) =\u003e (data['students'] as List)
          .map((json) =\u003e Student.fromMap(json))
          .toList(),
    );
  }
}
```

---

### Teacher Service (Example)

```dart
class TeacherService extends BaseService {
  TeacherService(super.client);
  
  Future\u003cList\u003cTeacher\u003e\u003e getTeachers();
  Future\u003cTeacher\u003e getTeacherById(String id);
  Future\u003cTeacher\u003e addTeacher(Teacher teacher);
  Future\u003cTeacher\u003e updateTeacher(String id, Teacher teacher);
  Future\u003cvoid\u003e deleteTeacher(String id);
}
```

---

### Attendance Service (Example)

```dart
class AttendanceService extends BaseService {
  AttendanceService(super.client);
  
  // Get attendance for a class
  Future\u003cList\u003cAttendanceRecord\u003e\u003e getAttendance(String classId, DateTime date);
  
  // Mark attendance
  Future\u003cvoid\u003e markAttendance(List\u003cAttendanceRecord\u003e records);
  
  // Get attendance summary
  Future\u003cAttendanceSummary\u003e getAttendanceSummary(String studentId);
}
```

---

## Authentication Flow

### 1. Login

**Endpoint**: `POST /auth/login`

**Request**:
```json
{
  "email": "user@example.com",
  "password": "password123",
  "role": "admin"
}
```

**Response**:
```json
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "user": {
    "id": "123",
    "name": "John Doe",
    "email": "user@example.com",
    "role": "admin"
  }
}
```

### 2. Forgot Password

**Endpoint**: `POST /auth/forgot-password`

**Request**:
```json
{
  "email": "user@example.com"
}
```

**Response**:
```json
{
  "success": true,
  "message": "OTP sent to email"
}
```

### 3. Verify OTP

**Endpoint**: `POST /auth/verify-otp`

**Request**:
```json
{
  "email": "user@example.com",
  "otp": "123456"
}
```

**Response**:
```json
{
  "success": true,
  "resetToken": "abc123..."
}
```

### 4. Reset Password

**Endpoint**: `POST /auth/reset-password`

**Request**:
```json
{
  "email": "user@example.com",
  "otp": "123456",
  "newPassword": "newpassword123"
}
```

**Response**:
```json
{
  "success": true,
  "message": "Password reset successful"
}
```

---

## Repository Pattern (Planned)

### Student Repository

```dart
abstract class StudentRepository {
  Future\u003cList\u003cStudent\u003e\u003e getStudents();
  Future\u003cStudent\u003e getStudentById(String id);
  Future\u003cStudent\u003e addStudent(Student student);
  Future\u003cStudent\u003e updateStudent(String id, Student student);
  Future\u003cvoid\u003e deleteStudent(String id);
}

class StudentRepositoryImpl implements StudentRepository {
  final StudentService _service;
  
  StudentRepositoryImpl(this._service);
  
  @override
  Future\u003cList\u003cStudent\u003e\u003e getStudents() async {
    try {
      return await _service.getStudents();
    } catch (e) {
      throw RepositoryException('Failed to fetch students: $e');
    }
  }
  
  // Implement other methods...
}
```

---

## Error Handling

### Exception Hierarchy

```dart
// Base exception
class AppException implements Exception {
  final String message;
  AppException(this.message);
}

// Network exceptions
class NetworkException extends AppException {
  NetworkException(super.message);
}

// Server exceptions
class ServerException extends AppException {
  ServerException(super.message);
}

// Validation exceptions
class ValidationException extends AppException {
  ValidationException(super.message);
}

// Authentication exceptions
class AuthException extends AppException {
  AuthException(super.message);
}
```

### Using Exceptions

```dart
try {
  final students = await studentService.getStudents();
} on NetworkException catch (e) {
  // Handle network error
  showError('Network error: ${e.message}');
} on ServerException catch (e) {
  // Handle server error
  showError('Server error: ${e.message}');
} catch (e) {
  // Handle unexpected error
  showError('Unexpected error: $e');
}
```

---

## Data Caching (Planned)

### Cache Strategy

```dart
class CachedStudentRepository implements StudentRepository {
  final StudentService _service;
  final CacheManager _cache;
  
  @override
  Future\u003cList\u003cStudent\u003e\u003e getStudents() async {
    // Try cache first
    final cached = await _cache.get\u003cList\u003cStudent\u003e\u003e('students');
    if (cached != null) return cached;
    
    // Fetch from API
    final students = await _service.getStudents();
    
    // Store in cache
    await _cache.set('students', students);
    
    return students;
  }
}
```

---

## Real-time Updates (Planned)

### WebSocket Integration

```dart
class RealtimeService {
  late WebSocketChannel _channel;
  
  void connect(String url) {
    _channel = WebSocketChannel.connect(Uri.parse(url));
  }
  
  Stream\u003cMessage\u003e get messages =\u003e _channel.stream
      .map((data) =\u003e Message.fromJson(json.decode(data)));
  
  void send(Message message) {
    _channel.sink.add(json.encode(message.toJson()));
  }
  
  void disconnect() {
    _channel.sink.close();
  }
}
```

---

## API Response Formats

### Success Response

```json
{
  "success": true,
  "data": {
    // Response data
  },
  "message": "Operation successful"
}
```

### Error Response

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Invalid input",
    "details": {
      "field": "email",
      "reason": "Invalid email format"
    }
  }
}
```

### Paginated Response

```json
{
  "success": true,
  "data": [...],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  }
}
```

---

## Best Practices

### 1. Error Handling
- Always handle network errors
- Provide meaningful error messages
- Log errors for debugging

### 2. Data Validation
- Validate on client and server
- Use proper data types
- Handle null values

### 3. Performance
- Implement caching
- Use pagination
- Optimize API calls

### 4. Security
- Never store sensitive data
- Use HTTPS only
- Implement proper authentication

---

## Testing APIs

### Unit Testing Services

```dart
void main() {
  group('StudentService', () {
    late MockDioClient mockClient;
    late StudentService service;
    
    setUp(() {
      mockClient = MockDioClient();
      service = StudentService(mockClient);
    });
    
    test('should fetch students successfully', () async {
      when(mockClient.get(any)).thenAnswer(
        (_) async =\u003e Response(
          data: {'students': [...]},
          statusCode: 200,
        ),
      );
      
      final students = await service.getStudents();
      
      expect(students, isNotEmpty);
      verify(mockClient.get(ApiEndpoints.students)).called(1);
    });
  });
}
```

---

## Future Enhancements

1. **GraphQL Integration** - More flexible data fetching
2. **Offline Mode** - Local database sync
3. **Push Notifications** - Real-time alerts
4. **File Upload** - Document management
5. **Batch Operations** - Bulk updates
6. **Advanced Search** - Full-text search
7. **Export** - CSV/PDF generation
8. **Analytics** - Usage tracking

---

## Conclusion

The API and services layer provides:
- Clean separation of concerns
- Consistent error handling
- Easy testing
- Scalable architecture

Follow these patterns when adding new services to maintain consistency and quality.
