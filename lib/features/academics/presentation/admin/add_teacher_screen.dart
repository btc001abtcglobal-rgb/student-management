// add_teacher_screen.dart
import 'package:flutter/material.dart';

class AddTeacherScreen extends StatefulWidget {
  const AddTeacherScreen({super.key});

  @override
  State<AddTeacherScreen> createState() => _AddTeacherScreenState();
}

class _AddTeacherScreenState extends State<AddTeacherScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);
  final Color successColor = const Color(0xFF10B981);
  final Color errorColor = const Color(0xFFEF4444);

  final _formKey = GlobalKey<FormState>();

  // Form controllers
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _employeeIdController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _emergencyContactController =
      TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();
  final TextEditingController _highestDegreeController =
      TextEditingController();
  final TextEditingController _certificationsController =
      TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _monthlySalaryController =
      TextEditingController();
  final TextEditingController _bankAccountController = TextEditingController();
  final TextEditingController _ifscController = TextEditingController();
  final TextEditingController _joiningDateController = TextEditingController();

  // Dropdown values
  String? _selectedGender;
  String? _selectedBloodGroup;
  String? _selectedDepartment;
  String? _selectedDesignation;
  String? _selectedClassTeacher;

  // Multi-select subjects
  List<String> _selectedSubjects = [];

  // File upload states
  bool _photoUploaded = false;
  bool _resumeUploaded = false;
  bool _certificatesUploaded = false;
  bool _idProofUploaded = false;
  bool _joiningLetterUploaded = false;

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
  final List<String> _departmentOptions = [
    'Science',
    'Arts',
    'Commerce',
    'Physical Education',
    'Languages',
  ];
  final List<String> _designationOptions = [
    'Teacher',
    'Senior Teacher',
    'HOD',
    'Coordinator',
    'Vice Principal',
    'Principal',
  ];
  final List<String> _classOptions = [
    'Not Assigned',
    'Class 1 - Section A',
    'Class 1 - Section B',
    'Class 2 - Section A',
    'Class 2 - Section B',
    'Class 3 - Section A',
    'Class 3 - Section B',
    'Class 4 - Section A',
    'Class 4 - Section B',
    'Class 5 - Section A',
    'Class 5 - Section B',
    'Class 6 - Section A',
    'Class 6 - Section B',
    'Class 7 - Section A',
    'Class 7 - Section B',
    'Class 8 - Section A',
    'Class 8 - Section B',
    'Class 9 - Section A',
    'Class 9 - Section B',
    'Class 10 - Section A',
    'Class 10 - Section B',
    'Class 11 - Science',
    'Class 11 - Commerce',
    'Class 11 - Arts',
    'Class 12 - Science',
    'Class 12 - Commerce',
    'Class 12 - Arts',
  ];
  final List<String> _subjectOptions = [
    'Mathematics',
    'Physics',
    'Chemistry',
    'Biology',
    'Computer Science',
    'English',
    'Hindi',
    'Sanskrit',
    'Social Studies',
    'History',
    'Geography',
    'Economics',
    'Business Studies',
    'Accountancy',
    'Physical Education',
    'Art',
    'Music',
    'Dance',
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _dobController.dispose();
    _employeeIdController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _emergencyContactController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pinController.dispose();
    _countryController.dispose();
    _highestDegreeController.dispose();
    _certificationsController.dispose();
    _experienceController.dispose();
    _monthlySalaryController.dispose();
    _bankAccountController.dispose();
    _ifscController.dispose();
    _joiningDateController.dispose();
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
          'Add New Teacher',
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
            onPressed: _saveTeacher,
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
              // A. Basic Information Section
              _buildSection(
                title: 'Basic Information',
                icon: Icons.person_outline_rounded,
                children: [
                  _buildTextField(
                    controller: _fullNameController,
                    label: 'Full Name',
                    hintText: 'Enter teacher full name',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter teacher name';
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
                ],
              ),

              const SizedBox(height: 24),

              // B. Employment Information Section
              _buildSection(
                title: 'Employment Information',
                icon: Icons.work_outline_rounded,
                children: [
                  _buildTextField(
                    controller: _employeeIdController,
                    label: 'Employee / Staff ID',
                    hintText: 'Enter employee ID',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter employee ID';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    value: _selectedDepartment,
                    label: 'Department',
                    hint: 'Select department',
                    items: _departmentOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedDepartment = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select department';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    value: _selectedDesignation,
                    label: 'Designation',
                    hint: 'Select designation',
                    items: _designationOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedDesignation = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select designation';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildDropdown(
                    value: _selectedClassTeacher,
                    label: 'Class Teacher Assignment',
                    hint: 'Select class teacher assignment',
                    items: _classOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedClassTeacher = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildMultiSelectSubjects(),
                  const SizedBox(height: 16),
                  _buildDateField(
                    controller: _joiningDateController,
                    label: 'Date of Joining',
                    hintText: 'Select date of joining',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // C. Contact Information Section
              _buildSection(
                title: 'Contact Information',
                icon: Icons.phone_rounded,
                children: [
                  _buildTextField(
                    controller: _mobileController,
                    label: 'Mobile Number',
                    hintText: 'Enter mobile number',
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter mobile number';
                      }
                      if (value.length != 10) {
                        return 'Please enter valid mobile number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _emailController,
                    label: 'Email',
                    hintText: 'Enter email address',
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter email address';
                      }
                      if (!RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      ).hasMatch(value)) {
                        return 'Please enter valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _emergencyContactController,
                    label: 'Emergency Contact',
                    hintText: 'Enter emergency contact number',
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // D. Address Section
              _buildSection(
                title: 'Address',
                icon: Icons.home_rounded,
                children: [
                  _buildTextField(
                    controller: _addressController,
                    label: 'Residential Address',
                    hintText: 'Enter complete address',
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: _cityController,
                          label: 'City',
                          hintText: 'Enter city',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildTextField(
                          controller: _stateController,
                          label: 'State',
                          hintText: 'Enter state',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: _pinController,
                          label: 'PIN Code',
                          hintText: 'Enter PIN code',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildTextField(
                          controller: _countryController,
                          label: 'Country',
                          hintText: 'Enter country',
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // E. Education & Experience Section
              _buildSection(
                title: 'Education & Experience',
                icon: Icons.school_rounded,
                children: [
                  _buildTextField(
                    controller: _highestDegreeController,
                    label: 'Highest Degree',
                    hintText: 'e.g., M.Sc, B.Ed, Ph.D',
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _certificationsController,
                    label: 'Certifications',
                    hintText: 'Additional certifications',
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _experienceController,
                    label: 'Previous Experience',
                    hintText: 'Previous school/company experience',
                    maxLines: 3,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // F. Documents Upload Section
              _buildSection(
                title: 'Documents Upload',
                icon: Icons.attach_file_rounded,
                children: [
                  _buildDocumentUpload(
                    title: 'Profile Photo',
                    isUploaded: _photoUploaded,
                    onTap: () => _uploadDocument('photo'),
                  ),
                  const SizedBox(height: 12),
                  _buildDocumentUpload(
                    title: 'Resume',
                    isUploaded: _resumeUploaded,
                    onTap: () => _uploadDocument('resume'),
                  ),
                  const SizedBox(height: 12),
                  _buildDocumentUpload(
                    title: 'Certificates',
                    isUploaded: _certificatesUploaded,
                    onTap: () => _uploadDocument('certificates'),
                  ),
                  const SizedBox(height: 12),
                  _buildDocumentUpload(
                    title: 'ID Proof',
                    isUploaded: _idProofUploaded,
                    onTap: () => _uploadDocument('id_proof'),
                  ),
                  const SizedBox(height: 12),
                  _buildDocumentUpload(
                    title: 'Joining Letter',
                    isUploaded: _joiningLetterUploaded,
                    onTap: () => _uploadDocument('joining_letter'),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // G. Salary Information Section (Optional)
              _buildSection(
                title: 'Salary Information (Optional)',
                icon: Icons.attach_money_rounded,
                children: [
                  _buildTextField(
                    controller: _monthlySalaryController,
                    label: 'Monthly Salary',
                    hintText: 'Enter monthly salary',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _bankAccountController,
                    label: 'Bank Account Number',
                    hintText: 'Enter bank account number',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _ifscController,
                    label: 'IFSC Code',
                    hintText: 'Enter IFSC code',
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveTeacher,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Teacher',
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
          value: value,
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

  Widget _buildMultiSelectSubjects() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Subjects Handled',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: textSecondary.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              if (_selectedSubjects.isNotEmpty) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _selectedSubjects.map((subject) {
                    return Chip(
                      label: Text(subject),
                      onDeleted: () {
                        setState(() {
                          _selectedSubjects.remove(subject);
                        });
                      },
                      deleteIcon: const Icon(Icons.close, size: 16),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
              ],
              ElevatedButton(
                onPressed: _showSubjectSelectionDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Select Subjects'),
              ),
            ],
          ),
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
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        controller.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void _showSubjectSelectionDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text('Select Subjects'),
            content: SizedBox(
              width: double.maxFinite,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _subjectOptions.length,
                itemBuilder: (context, index) {
                  final subject = _subjectOptions[index];
                  final isSelected = _selectedSubjects.contains(subject);
                  return CheckboxListTile(
                    title: Text(subject),
                    value: isSelected,
                    onChanged: (selected) {
                      setState(() {
                        if (selected == true) {
                          _selectedSubjects.add(subject);
                        } else {
                          _selectedSubjects.remove(subject);
                        }
                      });
                    },
                  );
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {});
                },
                child: const Text('Done'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _uploadDocument(String documentType) {
    // Simulate document upload
    setState(() {
      switch (documentType) {
        case 'photo':
          _photoUploaded = true;
          break;
        case 'resume':
          _resumeUploaded = true;
          break;
        case 'certificates':
          _certificatesUploaded = true;
          break;
        case 'id_proof':
          _idProofUploaded = true;
          break;
        case 'joining_letter':
          _joiningLetterUploaded = true;
          break;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${documentType.replaceAll('_', ' ')} uploaded successfully',
        ),
        backgroundColor: successColor,
      ),
    );
  }

  void _saveTeacher() {
    if (_formKey.currentState!.validate()) {
      // Form is valid, save the teacher data
      final teacherData = {
        'fullName': _fullNameController.text,
        'gender': _selectedGender,
        'dob': _dobController.text,
        'bloodGroup': _selectedBloodGroup,
        'employeeId': _employeeIdController.text,
        'department': _selectedDepartment,
        'designation': _selectedDesignation,
        'classTeacher': _selectedClassTeacher,
        'subjects': _selectedSubjects,
        'joiningDate': _joiningDateController.text,
        'mobile': _mobileController.text,
        'email': _emailController.text,
        'emergencyContact': _emergencyContactController.text,
        'address': _addressController.text,
        'city': _cityController.text,
        'state': _stateController.text,
        'pinCode': _pinController.text,
        'country': _countryController.text,
        'highestDegree': _highestDegreeController.text,
        'certifications': _certificationsController.text,
        'experience': _experienceController.text,
        'monthlySalary': _monthlySalaryController.text,
        'bankAccount': _bankAccountController.text,
        'ifscCode': _ifscController.text,
        'documents': {
          'photo': _photoUploaded,
          'resume': _resumeUploaded,
          'certificates': _certificatesUploaded,
          'idProof': _idProofUploaded,
          'joiningLetter': _joiningLetterUploaded,
        },
      };

      // Here you would typically save to database or API
      print('Teacher Data: $teacherData');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Teacher added successfully!'),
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
