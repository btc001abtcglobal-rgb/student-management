// student_profile_screen.dart
import 'package:flutter/material.dart';

class StudentProfileScreen extends StatefulWidget {
  final Map<String, dynamic> student;
  final String className;
  final String sectionName;

  const StudentProfileScreen({
    super.key,
    required this.student,
    required this.className,
    required this.sectionName,
  });

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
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
    'gender': 'Male',
    'age': '16 years',
    'motherTongue': 'Hindi',
    'nationality': 'Indian',
    'religion': 'Hindu',
    'caste': 'General',
    'admissionCategory': 'Merit',
    'previousSchool': 'ABC Public School',
    'transferCertificateNo': 'TC/2024/001',
    'syllabusType': 'CBSE',
    'electiveSubjects': ['Physics', 'Chemistry', 'Mathematics'],
    'secondLanguage': 'Hindi',
    'thirdLanguage': 'Sanskrit',
    'house': 'Blue House',
    'busRoute': 'Route A',
    'pickupPoint': 'Main Gate',
    'dropPoint': 'School Campus',
    'driverName': 'Raj Kumar',
    'transportFee': '₹12,000/year',
    'hostelBlock': 'Not Applicable',
    'roomNumber': 'N/A',
    'wardenName': 'N/A',
    'hostelFee': 'N/A',
    'feeCategory': 'General',
    'totalAnnualFee': '₹85,000',
    'paidAmount': '₹45,000',
    'pendingAmount': '₹40,000',
    'medicalConditions': 'None',
    'allergies': 'Dust Allergy',
    'emergencyContact': '+91 9876543210',
    'familyDoctor': 'Dr. Sharma - +91 9876543211',
    'vaccinationStatus': 'Complete',
    'documentsSubmitted': [
      'Birth Certificate',
      'Aadhar Card',
      'Previous Marksheet',
      'Address Proof',
    ],
  };

  final Map<String, dynamic> _parentDetails = {
    'fatherName': 'Rajesh Sharma',
    'fatherMobile': '+91 9876543210',
    'fatherOccupation': 'Business',
    'motherName': 'Sunita Sharma',
    'motherMobile': '+91 9876543211',
    'motherOccupation': 'Teacher',
    'guardianName': 'Rajesh Sharma',
    'guardianRelation': 'Father',
    'guardianContact': '+91 9876543210',
  };

  final Map<String, dynamic> _addressDetails = {
    'residentialAddress': '123 Main Street, Andheri West',
    'city': 'Mumbai',
    'state': 'Maharashtra',
    'pincode': '400053',
    'country': 'India',
    'permanentAddressSame': true,
  };

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Student Profile',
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
              const PopupMenuItem(value: 'edit', child: Text('Edit Student')),
              const PopupMenuItem(
                value: 'promote',
                child: Text('Promote to Next Class'),
              ),
              const PopupMenuItem(
                value: 'subjects',
                child: Text('Assign Subjects'),
              ),
              const PopupMenuItem(
                value: 'transport',
                child: Text('Assign Transport'),
              ),
              const PopupMenuItem(
                value: 'id_card',
                child: Text('Print ID Card'),
              ),
              const PopupMenuItem(
                value: 'bonafide',
                child: Text('Print Bonafide Certificate'),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete Student',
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
            // Student Header Card
            _buildStudentHeaderCard(isSmall),

            const SizedBox(height: 20),

            // 🔵 1. Student Basic Information
            _buildInfoSection(
              title: 'Student Basic Information',
              icon: Icons.person_outline_rounded,
              children: [
                _buildInfoRow('Full Name', widget.student['name']),
                _buildInfoRow('Admission Number', widget.student['id']),
                _buildInfoRow('Roll Number', widget.student['rollNo']),
                _buildInfoRow(
                  'Class',
                  '${widget.className}${widget.sectionName}',
                ),
                _buildInfoRow('Academic Year', _additionalData['academicYear']),
                _buildInfoRow('Gender', _additionalData['gender']),
                _buildInfoRow(
                  'Date of Birth',
                  _formatDate(widget.student['dob']),
                ),
                _buildInfoRow('Age', _additionalData['age']),
                _buildInfoRow('Blood Group', widget.student['bloodGroup']),
                _buildInfoRow('Mother Tongue', _additionalData['motherTongue']),
                _buildInfoRow('Nationality', _additionalData['nationality']),
                _buildInfoRow('Religion', _additionalData['religion']),
                _buildInfoRow('Caste/Community', _additionalData['caste']),
              ],
            ),

            const SizedBox(height: 20),

            // 🟢 2. Contact Details
            _buildInfoSection(
              title: 'Contact Details',
              icon: Icons.contact_phone_rounded,
              children: [
                _buildInfoRow('Mobile Number', widget.student['phone']),
                _buildInfoRow('Email ID', widget.student['email']),
                _buildInfoRow('WhatsApp Number', widget.student['phone']),
                _buildInfoRow('Alternate Contact', '+91 9876543219'),
              ],
            ),

            const SizedBox(height: 20),

            // 🟣 3. Parent / Guardian Details
            _buildInfoSection(
              title: 'Parent / Guardian Details',
              icon: Icons.family_restroom_rounded,
              children: [
                _buildSubSectionTitle('Father Details'),
                _buildInfoRow('Name', _parentDetails['fatherName']),
                _buildInfoRow('Mobile', _parentDetails['fatherMobile']),
                _buildInfoRow('Occupation', _parentDetails['fatherOccupation']),

                _buildSubSectionTitle('Mother Details'),
                _buildInfoRow('Name', _parentDetails['motherName']),
                _buildInfoRow('Mobile', _parentDetails['motherMobile']),
                _buildInfoRow('Occupation', _parentDetails['motherOccupation']),

                _buildSubSectionTitle('Guardian Details'),
                _buildInfoRow('Name', _parentDetails['guardianName']),
                _buildInfoRow('Relation', _parentDetails['guardianRelation']),
                _buildInfoRow('Contact', _parentDetails['guardianContact']),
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

            // 🟤 5. Admission Details
            _buildInfoSection(
              title: 'Admission Details',
              icon: Icons.assignment_ind_rounded,
              children: [
                _buildInfoRow(
                  'Date of Admission',
                  _formatDate(widget.student['joinDate']),
                ),
                _buildInfoRow(
                  'Admission Category',
                  _additionalData['admissionCategory'],
                ),
                _buildInfoRow(
                  'Previous School',
                  _additionalData['previousSchool'],
                ),
                _buildInfoRow(
                  'Transfer Certificate No.',
                  _additionalData['transferCertificateNo'],
                ),
                _buildDocumentsList(_additionalData['documentsSubmitted']),
              ],
            ),

            const SizedBox(height: 20),

            // 🔴 6. Academic Information
            _buildInfoSection(
              title: 'Academic Information',
              icon: Icons.school_rounded,
              children: [
                _buildInfoRow(
                  'Current Class',
                  '${widget.className}${widget.sectionName}',
                ),
                _buildInfoRow('Syllabus Type', _additionalData['syllabusType']),
                _buildInfoRow(
                  'Elective Subjects',
                  _additionalData['electiveSubjects'].join(', '),
                ),
                _buildInfoRow(
                  '2nd Language',
                  _additionalData['secondLanguage'],
                ),
                _buildInfoRow('3rd Language', _additionalData['thirdLanguage']),
                _buildInfoRow('House/Group', _additionalData['house']),
              ],
            ),

            const SizedBox(height: 20),

            // 🔵 7. Transport Details
            _buildInfoSection(
              title: 'Transport Details',
              icon: Icons.directions_bus_rounded,
              children: [
                _buildInfoRow('Bus Route', _additionalData['busRoute']),
                _buildInfoRow('Pickup Point', _additionalData['pickupPoint']),
                _buildInfoRow('Drop Point', _additionalData['dropPoint']),
                _buildInfoRow('Driver Name', _additionalData['driverName']),
                _buildInfoRow('Transport Fee', _additionalData['transportFee']),
              ],
            ),

            const SizedBox(height: 20),

            // 🟡 8. Hostel Details
            _buildInfoSection(
              title: 'Hostel Details',
              icon: Icons.house_rounded,
              children: [
                _buildInfoRow('Hostel Block', _additionalData['hostelBlock']),
                _buildInfoRow('Room Number', _additionalData['roomNumber']),
                _buildInfoRow('Warden Name', _additionalData['wardenName']),
                _buildInfoRow('Hostel Fee', _additionalData['hostelFee']),
              ],
            ),

            const SizedBox(height: 20),

            // 🟢 9. Fee Information
            _buildInfoSection(
              title: 'Fee Information',
              icon: Icons.attach_money_rounded,
              children: [
                _buildInfoRow('Fee Category', _additionalData['feeCategory']),
                _buildInfoRow(
                  'Total Annual Fee',
                  _additionalData['totalAnnualFee'],
                ),
                _buildInfoRow('Paid Amount', _additionalData['paidAmount']),
                _buildInfoRow(
                  'Pending Amount',
                  _additionalData['pendingAmount'],
                ),
                _buildFeeStatusChip(),
              ],
            ),

            const SizedBox(height: 20),

            // 🟣 10. Health Information
            _buildInfoSection(
              title: 'Health Information',
              icon: Icons.medical_services_rounded,
              children: [
                _buildInfoRow(
                  'Medical Conditions',
                  _additionalData['medicalConditions'],
                ),
                _buildInfoRow('Allergies', _additionalData['allergies']),
                _buildInfoRow(
                  'Emergency Contact',
                  _additionalData['emergencyContact'],
                ),
                _buildInfoRow('Family Doctor', _additionalData['familyDoctor']),
                _buildInfoRow(
                  'Vaccination Status',
                  _additionalData['vaccinationStatus'],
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

            const SizedBox(height: 20),

            // 🔵 12. Student Status
            _buildInfoSection(
              title: 'Student Status',
              icon: Icons.assignment_rounded,
              children: [
                _buildStatusRow('Fees Status', widget.student['fees']),
                _buildStatusRow('Student Status', widget.student['status']),
                _buildStatusRow('Attendance', widget.student['attendance']),
              ],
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

  Widget _buildStudentHeaderCard(bool isSmall) {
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
          // Student Avatar with upload option
          Stack(
            children: [
              Container(
                width: isSmall ? 70 : 80,
                height: isSmall ? 70 : 80,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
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

          // Student Basic Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.student['name'],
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
                  'Class ${widget.className}${widget.sectionName} • Roll No: ${widget.student['rollNo']}',
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    color: textSecondary,
                  ),
                ),
                Text(
                  'Admission No: ${widget.student['id']} • ${_additionalData['academicYear']}',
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
                      widget.student['fees'] == 'paid' ? 'Paid' : 'Pending',
                      widget.student['fees'] == 'paid'
                          ? successColor
                          : warningColor,
                    ),
                    _buildHeaderChip(
                      widget.student['status'].toString().toUpperCase(),
                      successColor,
                    ),
                    _buildHeaderChip(
                      'Attendance: ${widget.student['attendance']}',
                      primaryColor,
                    ),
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

          const SizedBox(width: 8), // FIXED SPACING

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
    final isPaid = value == 'paid';
    final isActive = value == 'active';

    final isGoodAttendance =
        (double.tryParse(value.replaceAll('%', '')) ?? 0) > 75;

    Color statusColor = textSecondary;

    if (label.contains('Fees')) {
      statusColor = isPaid ? successColor : warningColor;
    } else if (label.contains('Status')) {
      statusColor = isActive ? successColor : errorColor;
    } else if (label.contains('Attendance')) {
      statusColor = isGoodAttendance ? successColor : warningColor;
    }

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
                value.toUpperCase(),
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

  Widget _buildDocumentsList(List<String> documents) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(
          'Documents Submitted:',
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
      {'name': 'Student Photo', 'uploaded': true},
      {'name': 'Birth Certificate', 'uploaded': true},
      {'name': 'Aadhar Card', 'uploaded': true},
      {'name': 'Previous Marksheet', 'uploaded': true},
      {'name': 'Address Proof', 'uploaded': true},
      {'name': 'Transfer Certificate', 'uploaded': false},
      {'name': 'Medical Certificate', 'uploaded': false},
      {'name': 'Parent ID Proof', 'uploaded': false},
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

  Widget _buildFeeStatusChip() {
    final isFeePending = _additionalData['pendingAmount'] != '₹0';
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isFeePending
            ? warningColor.withOpacity(0.1)
            : successColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: isFeePending ? warningColor : successColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isFeePending
                ? Icons.warning_amber_rounded
                : Icons.check_circle_rounded,
            color: isFeePending ? warningColor : successColor,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            isFeePending ? 'Fee Pending' : 'Fee Paid',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isFeePending ? warningColor : successColor,
            ),
          ),
        ],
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
                onPressed: _callParent,
                icon: const Icon(
                  Icons.phone_rounded,
                  size: 18,
                  color: Colors.white,
                ),
                label: const Text(
                  'Call Parent',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white, // <-- Ensures text is white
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
              'Bonafide',
              Icons.description_rounded,
              () => _printBonafide(),
            ),
            _buildSmallActionButton(
              'Reports',
              Icons.analytics_rounded,
              () => _viewReports(),
            ),
            _buildSmallActionButton(
              'Promote',
              Icons.arrow_upward_rounded,
              () => _promoteStudent(),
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

  void _handleAction(String action) {
    switch (action) {
      case 'edit':
        _editStudent();
        break;
      case 'promote':
        _promoteStudent();
        break;
      case 'subjects':
        _assignSubjects();
        break;
      case 'transport':
        _assignTransport();
        break;
      case 'id_card':
        _printIdCard();
        break;
      case 'bonafide':
        _printBonafide();
        break;
      case 'delete':
        _deleteStudent();
        break;
    }
  }

  void _editStudent() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Edit ${widget.student['name']} details'),
        action: SnackBarAction(label: 'Undo', onPressed: () {}),
      ),
    );
  }

  void _sendEmail() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Send email to ${widget.student['name']}')),
    );
  }

  void _callParent() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Call ${_parentDetails['fatherName']} - ${_parentDetails['fatherMobile']}',
        ),
      ),
    );
  }

  void _uploadPhoto() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Upload student photo')));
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

  void _printBonafide() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Printing Bonafide Certificate...')),
    );
  }

  void _viewReports() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Viewing Student Reports...')));
  }

  void _promoteStudent() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Promote ${widget.student['name']} to next class'),
      ),
    );
  }

  void _assignSubjects() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Assign Subjects to Student')));
  }

  void _assignTransport() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Assign Transport Details')));
  }

  void _deleteStudent() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text(
          'Are you sure you want to delete ${widget.student['name']}? This action cannot be undone.',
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
                SnackBar(content: Text('Deleted ${widget.student['name']}')),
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
