import 'package:flutter/material.dart';
import 'package:student_management/core/theme/app_colors.dart';
import 'package:student_management/features/academics/presentation/admin/teachers_screen.dart'
    show Teacher;

class TeacherDetailsPage extends StatefulWidget {
  final Teacher teacher;
  final String className;
  final String sectionName;

  const TeacherDetailsPage({
    super.key,
    required this.teacher,
    required this.className,
    required this.sectionName,
  });

  @override
  State<TeacherDetailsPage> createState() => _TeacherDetailsPageState();
}

class _TeacherDetailsPageState extends State<TeacherDetailsPage> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);
  final Color successColor = const Color(0xFF10B981);
  final Color warningColor = const Color(0xFFF59E0B);
  final Color errorColor = const Color(0xFFEF4444);

  // Sample additional data - in real app, this would come from API
  final Map<String, dynamic> _additionalData = {
    'academicYear': '2024-25',
    'gender': 'Female',
    'age': '35 years',
    'dateOfBirth': '1989-05-15',
    'bloodGroup': 'B+',
    'nationality': 'Indian',
    'religion': 'Hindu',
    'maritalStatus': 'Married',
    'uanNumber': 'UAN123456789',
    'pfNumber': 'PF/2020/001',
    'esiNumber': 'ESI/2020/001',
    'teachingExperience': '10 years',
    'previousSchool': 'Delhi Public School',
    'joiningLetterNo': 'JL/2020/001',
    'appointmentDate': '2020-06-01',
    'probationPeriod': '6 months',
    'confirmationDate': '2021-01-01',
    'salaryGrade': 'Grade 3',
    'basicSalary': '₹45,000',
    'grossSalary': '₹65,000',
    'bankName': 'State Bank of India',
    'accountNumber': 'XXXXXX1234',
    'ifscCode': 'SBIN0000123',
    'panNumber': 'ABCDE1234F',
    'aadharNumber': 'XXXX XXXX 5678',
    'medicalConditions': 'None',
    'emergencyContact': '+91 9876543210',
    'familyDoctor': 'Dr. Verma - +91 9876543211',
    'documentsSubmitted': [
      'Educational Certificates',
      'Aadhar Card',
      'PAN Card',
      'Experience Letters',
      'Joining Letter',
    ],
  };

  final Map<String, dynamic> _addressDetails = {
    'residentialAddress': '456 Teacher Colony, Bandra East',
    'city': 'Mumbai',
    'state': 'Maharashtra',
    'pincode': '400051',
    'country': 'India',
    'permanentAddressSame': true,
  };

  final Map<String, dynamic> _educationalDetails = {
    'highestQualification': 'M.Sc. Mathematics',
    'university': 'University of Mumbai',
    'yearOfPassing': '2012',
    'percentage': '78%',
    'additionalQualifications': ['B.Ed.', 'NET Qualified'],
    'specialization': 'Advanced Mathematics',
    'researchPapers': '2 Published Papers',
  };

  final Map<String, dynamic> _timetableDetails = {
    'totalPeriods': '28 periods/week',
    'freePeriods': '4 periods/week',
    'subjectsHandled': ['Mathematics', 'Advanced Mathematics'],
    'classesAssigned': ['11A', '11B', '12A', '12B'],
    'classTeacherOf': '11A',
  };

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Teacher Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: surfaceColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) => _handleAction(value),
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(value: 'edit', child: Text('Edit Teacher')),
              const PopupMenuItem(
                value: 'timetable',
                child: Text('Assign Timetable'),
              ),
              const PopupMenuItem(
                value: 'subjects',
                child: Text('Assign Subjects'),
              ),
              const PopupMenuItem(
                value: 'classes',
                child: Text('Assign Classes'),
              ),
              const PopupMenuItem(value: 'salary', child: Text('Salary Slip')),
              const PopupMenuItem(
                value: 'id_card',
                child: Text('Print ID Card'),
              ),
              const PopupMenuItem(
                value: 'experience',
                child: Text('Experience Certificate'),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete Teacher',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isSmall ? 16 : 20),
        child: Column(
          children: [
            // Teacher Header Card
            _buildTeacherHeaderCard(isSmall),

            const SizedBox(height: 20),

            // 🔵 1. Teacher Basic Information
            _buildInfoSection(
              title: 'Teacher Basic Information',
              icon: Icons.person_outline_rounded,
              children: [
                _buildInfoRow('Full Name', widget.teacher.name),
                _buildInfoRow('Employee ID', widget.teacher.employeeId),
                _buildInfoRow('Designation', widget.teacher.designation),
                _buildInfoRow('Department', widget.teacher.department),
                _buildInfoRow('Academic Year', _additionalData['academicYear']),
                _buildInfoRow('Gender', _additionalData['gender']),
                _buildInfoRow(
                  'Date of Birth',
                  _formatDate(_additionalData['dateOfBirth']),
                ),
                _buildInfoRow('Age', _additionalData['age']),
                _buildInfoRow('Blood Group', _additionalData['bloodGroup']),
                _buildInfoRow('Nationality', _additionalData['nationality']),
                _buildInfoRow('Religion', _additionalData['religion']),
                _buildInfoRow(
                  'Marital Status',
                  _additionalData['maritalStatus'],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🟢 2. Employment Details
            _buildInfoSection(
              title: 'Employment Details',
              icon: Icons.work_rounded,
              children: [
                _buildInfoRow(
                  'Date of Joining',
                  _formatDate(widget.teacher.joinDate),
                ),
                _buildInfoRow(
                  'Appointment Date',
                  _formatDate(_additionalData['appointmentDate']),
                ),
                _buildInfoRow(
                  'Confirmation Date',
                  _formatDate(_additionalData['confirmationDate']),
                ),
                _buildInfoRow(
                  'Probation Period',
                  _additionalData['probationPeriod'],
                ),
                _buildInfoRow(
                  'Joining Letter No.',
                  _additionalData['joiningLetterNo'],
                ),
                _buildInfoRow(
                  'Previous School',
                  _additionalData['previousSchool'],
                ),
                _buildInfoRow(
                  'Teaching Experience',
                  _additionalData['teachingExperience'],
                ),
                _buildStatusRow('Employment Status', widget.teacher.status),
              ],
            ),

            const SizedBox(height: 20),

            // 🟣 3. Contact Details
            _buildInfoSection(
              title: 'Contact Details',
              icon: Icons.contact_phone_rounded,
              children: [
                _buildInfoRow('Mobile Number', widget.teacher.phone),
                _buildInfoRow('Email ID', widget.teacher.email),
                _buildInfoRow('WhatsApp Number', widget.teacher.phone),
                _buildInfoRow('Alternate Contact', '+91 9876543219'),
                _buildInfoRow(
                  'Emergency Contact',
                  _additionalData['emergencyContact'],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🟠 4. Address Details
            _buildInfoSection(
              title: 'Address Details',
              icon: Icons.home_rounded,
              children: [
                _buildSubSectionTitle('Residential Address'),
                _buildInfoRow('Address', _addressDetails['residentialAddress']),
                _buildInfoRow('City', _addressDetails['city']),
                _buildInfoRow('State', _addressDetails['state']),
                _buildInfoRow('Pincode', _addressDetails['pincode']),
                _buildInfoRow('Country', _addressDetails['country']),
                _buildInfoRow(
                  'Permanent Address',
                  _addressDetails['permanentAddressSame']
                      ? 'Same as Residential'
                      : 'Different',
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🟤 5. Educational Qualifications
            _buildInfoSection(
              title: 'Educational Qualifications',
              icon: Icons.school_rounded,
              children: [
                _buildInfoRow(
                  'Highest Qualification',
                  _educationalDetails['highestQualification'],
                ),
                _buildInfoRow('University', _educationalDetails['university']),
                _buildInfoRow(
                  'Year of Passing',
                  _educationalDetails['yearOfPassing'],
                ),
                _buildInfoRow(
                  'Percentage/GPA',
                  _educationalDetails['percentage'],
                ),
                _buildInfoRow(
                  'Specialization',
                  _educationalDetails['specialization'],
                ),
                _buildInfoRow(
                  'Research Papers',
                  _educationalDetails['researchPapers'],
                ),
                _buildDocumentsList(
                  _educationalDetails['additionalQualifications'],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔴 6. Teaching Information
            _buildInfoSection(
              title: 'Teaching Information',
              icon: Icons.class_rounded,
              children: [
                _buildInfoRow('Main Subject', widget.teacher.subject),
                _buildInfoRow(
                  'All Subjects',
                  widget.teacher.subjects.join(', '),
                ),
                _buildInfoRow(
                  'Classes Assigned',
                  _timetableDetails['classesAssigned'].join(', '),
                ),
                _buildInfoRow(
                  'Class Teacher Of',
                  _timetableDetails['classTeacherOf'],
                ),
                _buildInfoRow(
                  'Total Periods/Week',
                  _timetableDetails['totalPeriods'],
                ),
                _buildInfoRow(
                  'Free Periods/Week',
                  _timetableDetails['freePeriods'],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔵 7. Salary & Bank Details
            _buildInfoSection(
              title: 'Salary & Bank Details',
              icon: Icons.attach_money_rounded,
              children: [
                _buildInfoRow('Salary Grade', _additionalData['salaryGrade']),
                _buildInfoRow('Basic Salary', _additionalData['basicSalary']),
                _buildInfoRow('Gross Salary', _additionalData['grossSalary']),
                _buildInfoRow('Bank Name', _additionalData['bankName']),
                _buildInfoRow(
                  'Account Number',
                  _additionalData['accountNumber'],
                ),
                _buildInfoRow('IFSC Code', _additionalData['ifscCode']),
                _buildInfoRow('UAN Number', _additionalData['uanNumber']),
                _buildInfoRow('PF Number', _additionalData['pfNumber']),
                _buildInfoRow('ESI Number', _additionalData['esiNumber']),
              ],
            ),

            const SizedBox(height: 20),

            // 🟡 8. Document Details
            _buildInfoSection(
              title: 'Document Details',
              icon: Icons.badge_rounded,
              children: [
                _buildInfoRow('PAN Number', _additionalData['panNumber']),
                _buildInfoRow('Aadhar Number', _additionalData['aadharNumber']),
                _buildDocumentsList(_additionalData['documentsSubmitted']),
              ],
            ),

            const SizedBox(height: 20),

            // 🟢 9. Health Information
            _buildInfoSection(
              title: 'Health Information',
              icon: Icons.medical_services_rounded,
              children: [
                _buildInfoRow(
                  'Medical Conditions',
                  _additionalData['medicalConditions'],
                ),
                _buildInfoRow('Family Doctor', _additionalData['familyDoctor']),
                _buildInfoRow(
                  'Emergency Contact',
                  _additionalData['emergencyContact'],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🟣 10. Performance & Attendance
            _buildInfoSection(
              title: 'Performance & Attendance',
              icon: Icons.analytics_rounded,
              children: [
                _buildPerformanceIndicator(
                  'Attendance Rate',
                  '98%',
                  successColor,
                ),
                _buildPerformanceIndicator(
                  'Student Satisfaction',
                  '92%',
                  primaryColor,
                ),
                _buildPerformanceIndicator(
                  'Class Performance',
                  '85%',
                  warningColor,
                ),
                _buildPerformanceIndicator(
                  'Parent Feedback',
                  '4.7/5',
                  successColor,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🟠 11. Document Uploads
            _buildInfoSection(
              title: 'Document Uploads',
              icon: Icons.folder_rounded,
              children: [_buildDocumentGrid()],
            ),

            const SizedBox(height: 30),

            // Action Buttons
            _buildActionButtons(isSmall),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTeacherHeaderCard(bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 20 : 24),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Teacher Avatar with upload option
          Stack(
            children: [
              Container(
                width: isSmall ? 70 : 80,
                height: isSmall ? 70 : 80,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: widget.teacher.avatar.isNotEmpty
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          widget.teacher.avatar,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.person_rounded,
                              color: primaryColor,
                              size: isSmall ? 35 : 40,
                            );
                          },
                        ),
                      )
                    : Icon(
                        Icons.person_rounded,
                        color: primaryColor,
                        size: isSmall ? 35 : 40,
                      ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: _uploadPhoto,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt_rounded,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 16),

          // Teacher Basic Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.teacher.name,
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  '${widget.teacher.designation} • ${widget.teacher.department}',
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    color: textSecondary,
                  ),
                ),
                Text(
                  'Employee ID: ${widget.teacher.employeeId} • ${_additionalData['academicYear']}',
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _buildHeaderChip(
                      _getStatusDisplayText(widget.teacher.status),
                      _getStatusColor(widget.teacher.status),
                    ),
                    _buildHeaderChip(
                      'Exp: ${_additionalData['teachingExperience']}',
                      primaryColor,
                    ),
                    _buildHeaderChip('Attendance: 98%', successColor),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildInfoSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.05),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: primaryColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
              ],
            ),
          ),

          // Section Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildSubSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusRow(String label, String value) {
    final statusColor = _getStatusColor(value);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: textSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _getStatusDisplayText(value),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: statusColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceIndicator(String title, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: textSecondary,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentsList(List<String> documents) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(
          'Additional Qualifications:',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: documents.map((doc) => _buildDocumentChip(doc)).toList(),
        ),
      ],
    );
  }

  Widget _buildDocumentChip(String doc) {
    return Chip(
      label: Text(doc),
      backgroundColor: successColor.withOpacity(0.1),
      labelStyle: TextStyle(
        fontSize: 12,
        color: successColor,
        fontWeight: FontWeight.w500,
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );
  }

  Widget _buildDocumentGrid() {
    final documents = [
      {'name': 'Teacher Photo', 'uploaded': true},
      {'name': 'Educational Certificates', 'uploaded': true},
      {'name': 'Aadhar Card', 'uploaded': true},
      {'name': 'PAN Card', 'uploaded': true},
      {'name': 'Experience Letters', 'uploaded': true},
      {'name': 'Joining Letter', 'uploaded': true},
      {'name': 'Resume', 'uploaded': false},
      {'name': 'Medical Certificate', 'uploaded': false},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 3,
      ),
      itemCount: documents.length,
      itemBuilder: (context, index) {
        final doc = documents[index];
        return _buildDocumentItem(
          doc['name'] as String,
          doc['uploaded'] as bool,
        );
      },
    );
  }

  Widget _buildDocumentItem(String docName, bool isUploaded) {
    return Container(
      decoration: BoxDecoration(
        color: isUploaded
            ? successColor.withOpacity(0.1)
            : warningColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isUploaded ? successColor : warningColor,
          width: 1,
        ),
      ),
      child: ListTile(
        dense: true,
        leading: Icon(
          isUploaded ? Icons.check_circle_rounded : Icons.upload_rounded,
          color: isUploaded ? successColor : warningColor,
          size: 20,
        ),
        title: Text(
          docName,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: textPrimary,
          ),
        ),
        onTap: () => _handleDocumentAction(docName, isUploaded),
      ),
    );
  }

  Widget _buildActionButtons(bool isSmall) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _sendEmail,
                icon: const Icon(Icons.email_rounded, size: 18),
                label: const Text('Send Email'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _callTeacher,
                icon: const Icon(
                  Icons.phone_rounded,
                  size: 18,
                  color: Colors.white,
                ),
                label: const Text(
                  'Call Teacher',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildSmallActionButton(
              'Print ID Card',
              Icons.badge_rounded,
              () => _printIdCard(),
            ),
            _buildSmallActionButton(
              'Salary Slip',
              Icons.receipt_rounded,
              () => _generateSalarySlip(),
            ),
            _buildSmallActionButton(
              'Timetable',
              Icons.schedule_rounded,
              () => _viewTimetable(),
            ),
            _buildSmallActionButton(
              'Performance',
              Icons.analytics_rounded,
              () => _viewPerformance(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSmallActionButton(
    String text,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: Text(text),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return successColor;
      case 'onleave':
        return warningColor;
      case 'inactive':
        return errorColor;
      case 'retired':
        return textSecondary;
      default:
        return textSecondary;
    }
  }

  String _getStatusDisplayText(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return 'Active';
      case 'onleave':
        return 'On Leave';
      case 'inactive':
        return 'Inactive';
      case 'retired':
        return 'Retired';
      default:
        return status;
    }
  }

  void _handleAction(String action) {
    switch (action) {
      case 'edit':
        _editTeacher();
        break;
      case 'timetable':
        _assignTimetable();
        break;
      case 'subjects':
        _assignSubjects();
        break;
      case 'classes':
        _assignClasses();
        break;
      case 'salary':
        _generateSalarySlip();
        break;
      case 'id_card':
        _printIdCard();
        break;
      case 'experience':
        _generateExperienceCertificate();
        break;
      case 'delete':
        _deleteTeacher();
        break;
    }
  }

  void _editTeacher() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Edit ${widget.teacher.name} details'),
        action: SnackBarAction(label: 'Undo', onPressed: () {}),
      ),
    );
  }

  void _sendEmail() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Send email to ${widget.teacher.name}')),
    );
  }

  void _callTeacher() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Call ${widget.teacher.name} - ${widget.teacher.phone}'),
      ),
    );
  }

  void _uploadPhoto() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Upload teacher photo')));
  }

  void _handleDocumentAction(String docName, bool isUploaded) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${isUploaded ? 'View' : 'Upload'} $docName')),
    );
  }

  void _printIdCard() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Printing ID Card...')));
  }

  void _generateSalarySlip() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Generating Salary Slip...')));
  }

  void _viewTimetable() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Viewing Teacher Timetable...')),
    );
  }

  void _viewPerformance() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Viewing Performance Reports...')),
    );
  }

  void _assignTimetable() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Assign Timetable to Teacher')),
    );
  }

  void _assignSubjects() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Assign Subjects to Teacher')));
  }

  void _assignClasses() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Assign Classes to Teacher')));
  }

  void _generateExperienceCertificate() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Generating Experience Certificate...')),
    );
  }

  void _deleteTeacher() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Teacher'),
        content: Text(
          'Are you sure you want to delete ${widget.teacher.name}? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Deleted ${widget.teacher.name}')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: errorColor),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
