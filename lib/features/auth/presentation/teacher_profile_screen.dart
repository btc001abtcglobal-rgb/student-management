import 'package:flutter/material.dart';
import 'package:student_management/features/auth/presentation/teacher_edit_profile_screen.dart';

class TeacherProfileScreen extends StatefulWidget {
  const TeacherProfileScreen({super.key});

  @override
  State<TeacherProfileScreen> createState() => _TeacherProfileScreenState();
}

class _TeacherProfileScreenState extends State<TeacherProfileScreen> {
  // Define your primary color here
  static const Color primaryColor = Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;

  bool _notificationsEnabled = true;
  bool _emailNotifications = true;
  bool _pushNotifications = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Header with Back Button
            _buildAppBar(isSmall, isMedium),

            // Profile Content
            SliverPadding(
              padding: EdgeInsets.all(isSmall ? 16 : 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Profile Card
                  _buildProfileCard(isSmall, isMedium),
                  SizedBox(height: isSmall ? 20 : 24),

                  // Personal Information
                  _buildPersonalInfoSection(isSmall),
                  SizedBox(height: isSmall ? 20 : 24),

                  // Professional Details
                  _buildProfessionalSection(isSmall),
                  SizedBox(height: isSmall ? 20 : 24),

                  // Settings
                  _buildSettingsSection(isSmall),
                  SizedBox(height: isSmall ? 20 : 24),

                  // Actions
                  _buildActionButtons(isSmall),
                  SizedBox(height: 40),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(bool isSmall, bool isMedium) {
    return SliverAppBar(
      expandedHeight: isSmall ? 80 : 100,
      floating: false,
      pinned: true,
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
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          "My Profile",
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),
        centerTitle: true,
        background: Container(
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(bool isSmall, bool isMedium) {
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
          // Profile Photo and Basic Info
          Row(
            children: [
              // Profile Photo
              Container(
                width: isSmall ? 80 : 90,
                height: isSmall ? 80 : 90,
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
              const SizedBox(width: 16),

              // Basic Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Ms. Sarah Johnson",
                      style: TextStyle(
                        fontSize: isSmall ? 18 : 20,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    SizedBox(height: isSmall ? 4 : 6),
                    Text(
                      "Mathematics Teacher",
                      style: TextStyle(
                        fontSize: isSmall ? 14 : 15,
                        color: primaryColor, // Using primary color
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: isSmall ? 6 : 8),
                    Row(
                      children: [
                        Icon(
                          Icons.school_rounded,
                          size: isSmall ? 14 : 16,
                          color: const Color(0xFF64748B),
                        ),
                        SizedBox(width: isSmall ? 4 : 6),
                        Text(
                          "Greenwood High School",
                          style: TextStyle(
                            fontSize: isSmall ? 13 : 14,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isSmall ? 4 : 6),
                    Row(
                      children: [
                        Icon(
                          Icons.workspace_premium_rounded,
                          size: isSmall ? 14 : 16,
                          color: const Color(0xFF64748B),
                        ),
                        SizedBox(width: isSmall ? 4 : 6),
                        Text(
                          "5 Years Experience",
                          style: TextStyle(
                            fontSize: isSmall ? 13 : 14,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: isSmall ? 16 : 20),

          // Stats Row
          Container(
            padding: EdgeInsets.all(isSmall ? 16 : 20),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildProfileStat('156', 'Students', isSmall),
                Container(width: 1, height: 30, color: const Color(0xFFE2E8F0)),
                _buildProfileStat('5', 'Classes', isSmall),
                Container(width: 1, height: 30, color: const Color(0xFFE2E8F0)),
                _buildProfileStat('4.9', 'Rating', isSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStat(String value, String label, bool isSmall) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: isSmall ? 16 : 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: isSmall ? 2 : 4),
        Text(
          label,
          style: TextStyle(
            fontSize: isSmall ? 11 : 12,
            color: const Color(0xFF64748B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildPersonalInfoSection(bool isSmall) {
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
                  color: primaryColor.withOpacity(0.1), // Using primary color
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.person_outline_rounded,
                  color: primaryColor, // Using primary color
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

          _buildInfoRow(
            'Email',
            'sarah.j@greenwood.edu',
            Icons.email_rounded,
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildInfoRow(
            'Phone',
            '+1 (555) 123-4567',
            Icons.phone_rounded,
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildInfoRow(
            'Date of Birth',
            'March 15, 1985',
            Icons.cake_rounded,
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildInfoRow(
            'Address',
            '123 Education Lane, Boston, MA',
            Icons.home_rounded,
            isSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    String label,
    String value,
    IconData icon,
    bool isSmall,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: const Color(0xFF64748B)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  color: const Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: isSmall ? 2 : 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: isSmall ? 14 : 15,
                  color: const Color(0xFF1E293B),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Icon(
          Icons.chevron_right_rounded,
          size: 20,
          color: const Color(0xFF94A3B8),
        ),
      ],
    );
  }

  Widget _buildProfessionalSection(bool isSmall) {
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
                "Professional Details",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),

          _buildProfessionalRow('Employee ID', 'TEACH-78945', isSmall),
          SizedBox(height: isSmall ? 12 : 16),
          _buildProfessionalRow('Department', 'Mathematics & Science', isSmall),
          SizedBox(height: isSmall ? 12 : 16),
          _buildProfessionalRow('Joining Date', 'August 15, 2018', isSmall),
          SizedBox(height: isSmall ? 12 : 16),
          _buildProfessionalRow(
            'Qualifications',
            'M.Sc. Mathematics, B.Ed.',
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildProfessionalRow(
            'Subjects',
            'Mathematics, Advanced Math',
            isSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalRow(String label, String value, bool isSmall) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: TextStyle(
              fontSize: isSmall ? 13 : 14,
              color: const Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: TextStyle(
              fontSize: isSmall ? 13 : 14,
              color: const Color(0xFF1E293B),
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsSection(bool isSmall) {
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
                  color: const Color(0xFF8B5CF6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.settings_outlined,
                  color: Color(0xFF8B5CF6),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                "Preferences",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),

          _buildSettingSwitch(
            'Notifications',
            'Receive app notifications',
            _notificationsEnabled,
            (value) => setState(() => _notificationsEnabled = value),
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildSettingSwitch(
            'Email Notifications',
            'Get updates via email',
            _emailNotifications,
            (value) => setState(() => _emailNotifications = value),
            isSmall,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildSettingSwitch(
            'Push Notifications',
            'Instant push notifications',
            _pushNotifications,
            (value) => setState(() => _pushNotifications = value),
            isSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingSwitch(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
    bool isSmall,
  ) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: isSmall ? 14 : 15,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
              SizedBox(height: isSmall ? 2 : 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: isSmall ? 12 : 13,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: primaryColor, // Using primary color
        ),
      ],
    );
  }

  Widget _buildActionButtons(bool isSmall) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TeacherEditProfileScreen(),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor, // Using primary color
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            minimumSize: const Size(double.infinity, 56),
            elevation: 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.edit_rounded, size: 20),
              const SizedBox(width: 8),
              Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: isSmall ? 15 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: isSmall ? 12 : 16),
        OutlinedButton(
          onPressed: () {
            // Logout functionality
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFFEF4444),
            side: const BorderSide(color: Color(0xFFEF4444)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            minimumSize: const Size(double.infinity, 56),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.logout_rounded, size: 20),
              const SizedBox(width: 8),
              Text(
                'Logout',
                style: TextStyle(
                  fontSize: isSmall ? 15 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
