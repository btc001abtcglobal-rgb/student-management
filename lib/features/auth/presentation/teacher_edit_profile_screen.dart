import 'package:flutter/material.dart';

class TeacherEditProfileScreen extends StatefulWidget {
  const TeacherEditProfileScreen({super.key});

  @override
  State<TeacherEditProfileScreen> createState() =>
      _TeacherEditProfileScreenState();
}

class _TeacherEditProfileScreenState extends State<TeacherEditProfileScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;

  final TextEditingController _nameController = TextEditingController(
    text: "Ms. Sarah Johnson",
  );
  final TextEditingController _emailController = TextEditingController(
    text: "sarah.j@greenwood.edu",
  );
  final TextEditingController _phoneController = TextEditingController(
    text: "+1 (555) 123-4567",
  );
  final TextEditingController _addressController = TextEditingController(
    text: "123 Education Lane, Boston, MA",
  );
  final TextEditingController _qualificationController = TextEditingController(
    text: "M.Sc. Mathematics, B.Ed.",
  );
  final TextEditingController _subjectsController = TextEditingController(
    text: "Mathematics, Advanced Math",
  );

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _qualificationController.dispose();
    _subjectsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: surfaceColor,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18,
              color: Color(0xFF475569),
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Edit Profile",
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _saveProfile,
            child: Text(
              'Save',
              style: TextStyle(
                fontSize: isSmall ? 14 : 16,
                color: primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.all(isSmall ? 16 : 20),
          child: Column(
            children: [
              // Profile Photo Section
              _buildProfilePhotoSection(isSmall),
              SizedBox(height: isSmall ? 20 : 24),

              // Personal Information Form
              _buildPersonalInfoForm(isSmall),
              SizedBox(height: isSmall ? 20 : 24),

              // Professional Information Form
              _buildProfessionalInfoForm(isSmall),
              SizedBox(height: isSmall ? 20 : 24),

              // Save Button
              _buildSaveButton(isSmall),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePhotoSection(bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 20 : 24),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: isSmall ? 100 : 120,
                height: isSmall ? 100 : 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1566753323558-f4e0952af115?w=150&h=150&fit=crop&crop=face',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: isSmall ? 36 : 40,
                  height: isSmall ? 36 : 40,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.camera_alt_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                    onPressed: _changeProfilePhoto,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 12 : 16),
          Text(
            'Change Profile Photo',
            style: TextStyle(
              fontSize: isSmall ? 14 : 15,
              color: primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoForm(bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.person_outline_rounded,
                  color: primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                "Personal Information",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),

          _buildFormField(
            'Full Name',
            'Enter your full name',
            Icons.person_rounded,
            _nameController,
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildFormField(
            'Email Address',
            'Enter your email address',
            Icons.email_rounded,
            _emailController,
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildFormField(
            'Phone Number',
            'Enter your phone number',
            Icons.phone_rounded,
            _phoneController,
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildFormField(
            'Address',
            'Enter your address',
            Icons.home_rounded,
            _addressController,
            isSmall,
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalInfoForm(bool isSmall) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.work_outline_rounded,
                  color: Color(0xFF10B981),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                "Professional Information",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),

          _buildFormField(
            'Qualifications',
            'Enter your qualifications',
            Icons.school_rounded,
            _qualificationController,
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildFormField(
            'Subjects',
            'Enter subjects you teach',
            Icons.menu_book_rounded,
            _subjectsController,
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildDropdownField(
            'Department',
            'Select department',
            Icons.business_rounded,
            [
              'Mathematics & Science',
              'Languages',
              'Social Sciences',
              'Arts',
              'Physical Education',
            ],
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildDropdownField(
            'Experience Level',
            'Select experience',
            Icons.workspace_premium_rounded,
            ['0-2 years', '3-5 years', '6-10 years', '10+ years'],
            isSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildFormField(
    String label,
    String hint,
    IconData icon,
    TextEditingController controller,
    bool isSmall, {
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isSmall ? 14 : 15,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: isSmall ? 6 : 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
              prefixIcon: Icon(icon, color: const Color(0xFF64748B)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(
    String label,
    String hint,
    IconData icon,
    List<String> options,
    bool isSmall,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isSmall ? 14 : 15,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: isSmall ? 6 : 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                hint: Text(
                  hint,
                  style: const TextStyle(color: Color(0xFF64748B)),
                ),
                icon: Icon(
                  Icons.arrow_drop_down_rounded,
                  color: const Color(0xFF64748B),
                ),
                items: options.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) {
                  // Handle dropdown change
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton(bool isSmall) {
    return ElevatedButton(
      onPressed: _saveProfile,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: const Size(double.infinity, 56),
        elevation: 0,
      ),
      child: Text(
        'Save Changes',
        style: TextStyle(
          fontSize: isSmall ? 16 : 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void _changeProfilePhoto() {
    // Implement photo change functionality
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Profile Photo'),
        content: const Text('Choose an option to update your profile photo'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement camera functionality
            },
            child: const Text('Take Photo'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement gallery functionality
            },
            child: const Text('Choose from Gallery'),
          ),
        ],
      ),
    );
  }

  void _saveProfile() {
    // Implement save profile functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Profile updated successfully'),
        backgroundColor: primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
    Navigator.pop(context);
  }
}
