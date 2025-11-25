// add_student_screen.dart
import 'package:flutter/material.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);
  final Color successColor = const Color(0xFF10B981);
  final Color errorColor = const Color(0xFFEF4444);

  final _formKey = GlobalKey<FormState>();

  // Form controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _admissionNoController = TextEditingController();
  final TextEditingController _rollNoController = TextEditingController();
  final TextEditingController _fatherNameController = TextEditingController();
  final TextEditingController _fatherMobileController = TextEditingController();
  final TextEditingController _motherNameController = TextEditingController();
  final TextEditingController _motherMobileController = TextEditingController();
  final TextEditingController _guardianNameController = TextEditingController();
  final TextEditingController _guardianMobileController =
      TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();

  // Dropdown values
  String? _selectedGender;
  String? _selectedBloodGroup;
  String? _selectedClass;
  String? _selectedSection;
  String? _selectedAcademicYear;
  String? _selectedSecondLanguage;
  String? _selectedThirdLanguage;

  // File upload states
  bool _photoUploaded = false;
  bool _birthCertificateUploaded = false;
  bool _idProofUploaded = false;
  bool _transferCertificateUploaded = false;

  // Dropdown options
  final List<String> _genderOptions = ['Male', 'Female', 'Other'];
  final List<String> _bloodGroupOptions = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];
  final List<String> _classOptions = ['7', '8', '9', '10', '11', '12'];
  final List<String> _sectionOptions = ['A', 'B', 'C', 'D', 'E'];
  final List<String> _academicYearOptions = [
    '2024-2025',
    '2023-2024',
    '2022-2023',
  ];
  final List<String> _languageOptions = [
    'Hindi',
    'Sanskrit',
    'French',
    'German',
    'Spanish',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _admissionNoController.dispose();
    _rollNoController.dispose();
    _fatherNameController.dispose();
    _fatherMobileController.dispose();
    _motherNameController.dispose();
    _motherMobileController.dispose();
    _guardianNameController.dispose();
    _guardianMobileController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Add New Student',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: surfaceColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          TextButton(
            onPressed: _saveStudent,
            child: const Text(
              'Save',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isSmall ? 16 : 20),
          child: Column(
            children: [
              // Basic Details Section
              _buildSection(
                title: 'Basic Details',
                icon: Icons.person_outline_rounded,
                children: [
                  _buildTextField(
                    controller: _nameController,
                    label: 'Full Name',
                    hintText: 'Enter student full name',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter student name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    value: _selectedGender,
                    label: 'Gender',
                    hint: 'Select gender',
                    items: _genderOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedGender = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select gender';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDateField(
                    controller: _dobController,
                    label: 'Date of Birth',
                    hintText: 'Select date of birth',
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    value: _selectedBloodGroup,
                    label: 'Blood Group',
                    hint: 'Select blood group',
                    items: _bloodGroupOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedBloodGroup = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _admissionNoController,
                    label: 'Admission Number',
                    hintText: 'Enter admission number',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter admission number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _rollNoController,
                    label: 'Roll Number',
                    hintText: 'Enter roll number',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter roll number';
                      }
                      return null;
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Class Details Section
              _buildSection(
                title: 'Class Details',
                icon: Icons.school_rounded,
                children: [
                  _buildDropdown(
                    value: _selectedClass,
                    label: 'Class',
                    hint: 'Select class',
                    items: _classOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedClass = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select class';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    value: _selectedSection,
                    label: 'Section',
                    hint: 'Select section',
                    items: _sectionOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedSection = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select section';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    value: _selectedAcademicYear,
                    label: 'Academic Year',
                    hint: 'Select academic year',
                    items: _academicYearOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedAcademicYear = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select academic year';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    value: _selectedSecondLanguage,
                    label: 'Second Language',
                    hint: 'Select second language',
                    items: _languageOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedSecondLanguage = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    value: _selectedThirdLanguage,
                    label: 'Third Language',
                    hint: 'Select third language',
                    items: _languageOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedThirdLanguage = value;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Parent Details Section
              _buildSection(
                title: 'Parent Details',
                icon: Icons.family_restroom_rounded,
                children: [
                  _buildTextField(
                    controller: _fatherNameController,
                    label: 'Father Name',
                    hintText: 'Enter father\'s name',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _fatherMobileController,
                    label: 'Father Mobile',
                    hintText: 'Enter father\'s mobile number',
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _motherNameController,
                    label: 'Mother Name',
                    hintText: 'Enter mother\'s name',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _motherMobileController,
                    label: 'Mother Mobile',
                    hintText: 'Enter mother\'s mobile number',
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Guardian Details Section
              _buildSection(
                title: 'Guardian Details',
                icon: Icons.person_pin_rounded,
                children: [
                  _buildTextField(
                    controller: _guardianNameController,
                    label: 'Guardian Name',
                    hintText: 'Enter guardian\'s name',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _guardianMobileController,
                    label: 'Guardian Mobile',
                    hintText: 'Enter guardian\'s mobile number',
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Address Details Section
              _buildSection(
                title: 'Address Details',
                icon: Icons.home_rounded,
                children: [
                  _buildTextField(
                    controller: _addressController,
                    label: 'Address',
                    hintText: 'Enter complete address',
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _cityController,
                    label: 'City',
                    hintText: 'Enter city',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _pincodeController,
                    label: 'Pincode',
                    hintText: 'Enter pincode',
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Documents Upload Section
              _buildSection(
                title: 'Documents Upload',
                icon: Icons.attach_file_rounded,
                children: [
                  _buildDocumentUpload(
                    title: 'Student Photo',
                    isUploaded: _photoUploaded,
                    onTap: () => _uploadDocument('photo'),
                  ),
                  const SizedBox(height: 12),
                  _buildDocumentUpload(
                    title: 'Birth Certificate',
                    isUploaded: _birthCertificateUploaded,
                    onTap: () => _uploadDocument('birth_certificate'),
                  ),
                  const SizedBox(height: 12),
                  _buildDocumentUpload(
                    title: 'ID Proof',
                    isUploaded: _idProofUploaded,
                    onTap: () => _uploadDocument('id_proof'),
                  ),
                  const SizedBox(height: 12),
                  _buildDocumentUpload(
                    title: 'Transfer Certificate',
                    isUploaded: _transferCertificateUploaded,
                    onTap: () => _uploadDocument('transfer_certificate'),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveStudent,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Student',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: textSecondary.withOpacity(0.3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: textSecondary.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: primaryColor),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String? value,
    required String label,
    required String hint,
    required List<String> items,
    required Function(String?) onChanged,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: value,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: textSecondary.withOpacity(0.3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: textSecondary.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: primaryColor),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          items: items.map((String item) {
            return DropdownMenuItem<String>(value: item, child: Text(item));
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String label,
    required String hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          readOnly: true,
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: textSecondary.withOpacity(0.3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: textSecondary.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: primaryColor),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            suffixIcon: IconButton(
              icon: const Icon(Icons.calendar_today_rounded),
              onPressed: () => _selectDate(controller),
            ),
          ),
          onTap: () => _selectDate(controller),
        ),
      ],
    );
  }

  Widget _buildDocumentUpload({
    required String title,
    required bool isUploaded,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isUploaded ? successColor : textSecondary.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isUploaded ? Icons.check_circle_rounded : Icons.upload_rounded,
            color: isUploaded ? successColor : primaryColor,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: textPrimary,
              ),
            ),
          ),
          TextButton(
            onPressed: onTap,
            child: Text(
              isUploaded ? 'Change' : 'Upload',
              style: TextStyle(
                color: primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _selectDate(TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        controller.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void _uploadDocument(String documentType) {
    // Simulate document upload
    setState(() {
      switch (documentType) {
        case 'photo':
          _photoUploaded = true;
          break;
        case 'birth_certificate':
          _birthCertificateUploaded = true;
          break;
        case 'id_proof':
          _idProofUploaded = true;
          break;
        case 'transfer_certificate':
          _transferCertificateUploaded = true;
          break;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$documentType uploaded successfully'),
        backgroundColor: successColor,
      ),
    );
  }

  void _saveStudent() {
    if (_formKey.currentState!.validate()) {
      // Form is valid, save the student data
      final studentData = {
        'name': _nameController.text,
        'gender': _selectedGender,
        'dob': _dobController.text,
        'bloodGroup': _selectedBloodGroup,
        'admissionNo': _admissionNoController.text,
        'rollNo': _rollNoController.text,
        'class': _selectedClass,
        'section': _selectedSection,
        'academicYear': _selectedAcademicYear,
        'secondLanguage': _selectedSecondLanguage,
        'thirdLanguage': _selectedThirdLanguage,
        'fatherName': _fatherNameController.text,
        'fatherMobile': _fatherMobileController.text,
        'motherName': _motherNameController.text,
        'motherMobile': _motherMobileController.text,
        'guardianName': _guardianNameController.text,
        'guardianMobile': _guardianMobileController.text,
        'address': _addressController.text,
        'city': _cityController.text,
        'pincode': _pincodeController.text,
        'documents': {
          'photo': _photoUploaded,
          'birthCertificate': _birthCertificateUploaded,
          'idProof': _idProofUploaded,
          'transferCertificate': _transferCertificateUploaded,
        },
      };

      // Here you would typically save to database or API
      print('Student Data: $studentData');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Student added successfully!'),
          backgroundColor: successColor,
          action: SnackBarAction(
            label: 'OK',
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
      );

      // Navigate back after a delay
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.of(context).pop();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please fill all required fields'),
          backgroundColor: errorColor,
        ),
      );
    }
  }
}
