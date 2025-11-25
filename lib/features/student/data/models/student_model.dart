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

  Student({
    required this.id,
    required this.name,
    required this.className,
    required this.section,
    required this.rollNo,
    required this.attendance,
    required this.feesStatus,
    required this.parentName,
    required this.phone,
    required this.email,
    required this.address,
    required this.dob,
    required this.joinDate,
    required this.bloodGroup,
    required this.status,
  });

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      className: map['class'] ?? '',
      section: map['section'] ?? '',
      rollNo: map['rollNo'] ?? '',
      attendance: map['attendance'] ?? '',
      feesStatus: map['fees'] ?? 'pending',
      parentName: map['parent'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      address: map['address'] ?? '',
      dob: DateTime.parse(map['dob'] ?? DateTime.now().toIso8601String()),
      joinDate: DateTime.parse(
        map['joinDate'] ?? DateTime.now().toIso8601String(),
      ),
      bloodGroup: map['bloodGroup'] ?? '',
      status: map['status'] ?? 'active',
    );
  }
}

class ClassSection {
  final String name;
  final int studentCount;
  final String teacherName;

  ClassSection({
    required this.name,
    required this.studentCount,
    required this.teacherName,
  });

  factory ClassSection.fromMap(Map<String, dynamic> map) {
    return ClassSection(
      name: map['name'] ?? '',
      studentCount: map['students'] ?? 0,
      teacherName: map['teacher'] ?? '',
    );
  }

  // Helper to get class number and section letter
  String get classNumber => name.replaceAll(RegExp(r'[^0-9]'), '');
  String get sectionLetter {
    final match = RegExp(
      r'[A-Z]',
    ).firstMatch(name.substring(classNumber.length));
    return match?.group(0) ?? 'A';
  }
}

class ClassDistribution {
  final String className;
  final int totalStudents;
  final int totalSections;

  ClassDistribution({
    required this.className,
    required this.totalStudents,
    required this.totalSections,
  });

  factory ClassDistribution.fromMap(Map<String, dynamic> map) {
    return ClassDistribution(
      className: map['class'] ?? '',
      totalStudents: map['students'] ?? 0,
      totalSections: map['sections'] ?? 0,
    );
  }
}
