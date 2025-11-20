import 'package:flutter/material.dart';

class ParentProfileScreen extends StatefulWidget {
  const ParentProfileScreen({super.key});

  @override
  State<ParentProfileScreen> createState() => _ParentProfileScreenState();
}

class _ParentProfileScreenState extends State<ParentProfileScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color secondaryColor = const Color(0xFF667EEA);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);
  final Color surfaceColor = Colors.white;

  bool _notificationsEnabled = true;
  bool _emailUpdates = true;
  bool _smsAlerts = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // App Bar
            SliverAppBar(
              backgroundColor: surfaceColor,
              elevation: 0,
              title: _buildAppBar(isSmall, isTablet),
              pinned: true,
              surfaceTintColor: surfaceColor,
              shadowColor: Colors.black.withOpacity(0.1),
              actions: [
                IconButton(
                  icon: Icon(
                    Icons.edit_rounded,
                    color: primaryColor,
                    size: isSmall ? 20 : 22,
                  ),
                  onPressed: () {
                    // Navigate to edit profile
                  },
                ),
              ],
            ),

            // Main Content
            SliverList(
              delegate: SliverChildListDelegate([
                Padding(
                  padding: EdgeInsets.all(
                    isSmall
                        ? 16
                        : isTablet
                        ? 24
                        : 20,
                  ),
                  child: Column(
                    children: [
                      // Profile Header
                      _buildProfileHeader(isSmall, isTablet),
                      SizedBox(height: isSmall ? 24 : 32),

                      // Student Information
                      _buildStudentInfo(isSmall, isTablet),
                      SizedBox(height: isSmall ? 24 : 32),

                      // Parent Information
                      _buildParentInfo(isSmall, isTablet),
                      SizedBox(height: isSmall ? 24 : 32),

                      // Settings
                      _buildSettingsSection(isSmall, isTablet),
                      SizedBox(height: isSmall ? 24 : 32),

                      // Actions
                      _buildActionButtons(isSmall, isTablet),
                      SizedBox(height: isSmall ? 16 : 20),
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(bool isSmall, bool isTablet) {
    return Row(
      children: [
        // Back Button
        Container(
          width: isSmall ? 40 : 44,
          height: isSmall ? 40 : 44,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: textPrimary,
              size: isSmall ? 20 : 22,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
            padding: EdgeInsets.zero,
          ),
        ),
        SizedBox(width: isSmall ? 12 : 16),

        // Title
        Text(
          'Profile',
          style: TextStyle(
            fontSize: isSmall ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileHeader(bool isSmall, bool isTablet) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isSmall
            ? 20
            : isTablet
            ? 28
            : 24,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryColor, secondaryColor],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 25,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Profile Photo
          Stack(
            children: [
              Container(
                width: isSmall
                    ? 100
                    : isTablet
                    ? 140
                    : 120,
                height: isSmall
                    ? 100
                    : isTablet
                    ? 140
                    : 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 4,
                  ),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=150&h=150&fit=crop&crop=face',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: isSmall ? 32 : 36,
                  height: isSmall ? 32 : 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: primaryColor, width: 2),
                  ),
                  child: Icon(
                    Icons.camera_alt_rounded,
                    color: primaryColor,
                    size: isSmall ? 16 : 18,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),

          // Student Name
          Text(
            'Emma Johnson',
            style: TextStyle(
              fontSize: isSmall
                  ? 20
                  : isTablet
                  ? 26
                  : 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4),

          // Class Info
          Text(
            'Class 8A • Roll No: 015',
            style: TextStyle(
              fontSize: isSmall
                  ? 14
                  : isTablet
                  ? 16
                  : 15,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          SizedBox(height: isSmall ? 12 : 16),

          // Academic Info
          Container(
            padding: EdgeInsets.all(isSmall ? 12 : 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAcademicStat('Attendance', '95%', isSmall, isTablet),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.white.withOpacity(0.3),
                ),
                _buildAcademicStat('Overall Grade', 'A-', isSmall, isTablet),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.white.withOpacity(0.3),
                ),
                _buildAcademicStat('Rank', '12', isSmall, isTablet),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAcademicStat(
    String label,
    String value,
    bool isSmall,
    bool isTablet,
  ) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: isSmall
                ? 14
                : isTablet
                ? 16
                : 15,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: isSmall
                ? 10
                : isTablet
                ? 12
                : 11,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildStudentInfo(bool isSmall, bool isTablet) {
    return _buildSectionCard(
      title: 'Student Information',
      icon: Icons.school_rounded,
      iconColor: const Color(0xFF10B981),
      children: [
        _buildInfoRow(
          'Full Name',
          'Emma Johnson',
          Icons.person_outline_rounded,
          isSmall,
          isTablet,
        ),
        _buildInfoRow(
          'Date of Birth',
          'March 15, 2012',
          Icons.cake_rounded,
          isSmall,
          isTablet,
        ),
        _buildInfoRow(
          'Gender',
          'Female',
          Icons.female_rounded,
          isSmall,
          isTablet,
        ),
        _buildInfoRow(
          'Blood Group',
          'O+',
          Icons.favorite_outline_rounded,
          isSmall,
          isTablet,
        ),
        _buildInfoRow(
          'Admission Date',
          'April 1, 2020',
          Icons.calendar_today_rounded,
          isSmall,
          isTablet,
        ),
      ],
      isSmall: isSmall,
      isTablet: isTablet,
    );
  }

  Widget _buildParentInfo(bool isSmall, bool isTablet) {
    return _buildSectionCard(
      title: 'Parent Information',
      icon: Icons.family_restroom_rounded,
      iconColor: const Color(0xFF8B5CF6),
      children: [
        _buildInfoRow(
          'Father\'s Name',
          'Michael Johnson',
          Icons.person_2_outlined,
          isSmall,
          isTablet,
        ),
        _buildInfoRow(
          'Mother\'s Name',
          'Sarah Johnson',
          Icons.person_2_outlined,
          isSmall,
          isTablet,
        ),
        _buildInfoRow(
          'Contact Number',
          '+1 (555) 123-4567',
          Icons.phone_rounded,
          isSmall,
          isTablet,
        ),
        _buildInfoRow(
          'Email Address',
          'michael.j@email.com',
          Icons.email_rounded,
          isSmall,
          isTablet,
        ),
        _buildInfoRow(
          'Address',
          '123 Main Street, City, State 12345',
          Icons.home_rounded,
          isSmall,
          isTablet,
        ),
      ],
      isSmall: isSmall,
      isTablet: isTablet,
    );
  }

  Widget _buildSettingsSection(bool isSmall, bool isTablet) {
    return _buildSectionCard(
      title: 'Notification Settings',
      icon: Icons.notifications_active_rounded,
      iconColor: const Color(0xFFF59E0B),
      children: [
        _buildSettingSwitch(
          'Push Notifications',
          'Receive app notifications',
          _notificationsEnabled,
          (value) {
            setState(() {
              _notificationsEnabled = value;
            });
          },
          isSmall,
          isTablet,
        ),
        _buildSettingSwitch(
          'Email Updates',
          'Get updates via email',
          _emailUpdates,
          (value) {
            setState(() {
              _emailUpdates = value;
            });
          },
          isSmall,
          isTablet,
        ),
        _buildSettingSwitch(
          'SMS Alerts',
          'Important alerts via SMS',
          _smsAlerts,
          (value) {
            setState(() {
              _smsAlerts = value;
            });
          },
          isSmall,
          isTablet,
        ),
      ],
      isSmall: isSmall,
      isTablet: isTablet,
    );
  }

  Widget _buildActionButtons(bool isSmall, bool isTablet) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: isSmall
              ? 48
              : isTablet
              ? 56
              : 52,
          child: OutlinedButton(
            onPressed: () {
              // Change password
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: primaryColor,
              side: BorderSide(color: primaryColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_reset_rounded, size: isSmall ? 18 : 20),
                SizedBox(width: 8),
                Text(
                  'Change Password',
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: isSmall ? 12 : 16),
        SizedBox(
          width: double.infinity,
          height: isSmall
              ? 48
              : isTablet
              ? 56
              : 52,
          child: OutlinedButton(
            onPressed: () {
              _showLogoutDialog();
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFEF4444),
              side: const BorderSide(color: Color(0xFFEF4444)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.logout_rounded, size: isSmall ? 18 : 20),
                SizedBox(width: 8),
                Text(
                  'Logout',
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
    required bool isSmall,
    required bool isTablet,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(
        isSmall
            ? 16
            : isTablet
            ? 20
            : 20,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: isSmall
                      ? 18
                      : isTablet
                      ? 22
                      : 20,
                ),
              ),
              SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: isSmall
                      ? 16
                      : isTablet
                      ? 18
                      : 17,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: isSmall ? 16 : 20),

          // Section Content
          Column(
            children: children
                .map(
                  (child) => Padding(
                    padding: EdgeInsets.only(
                      bottom: child == children.last
                          ? 0
                          : isSmall
                          ? 12
                          : 16,
                    ),
                    child: child,
                  ),
                )
                .toList(),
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
    bool isTablet,
  ) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 12 : 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: isSmall
                ? 36
                : isTablet
                ? 44
                : 40,
            height: isSmall
                ? 36
                : isTablet
                ? 44
                : 40,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: primaryColor,
              size: isSmall
                  ? 18
                  : isTablet
                  ? 22
                  : 20,
            ),
          ),
          SizedBox(width: isSmall ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 12
                        : isTablet
                        ? 14
                        : 13,
                    color: textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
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
    bool isTablet,
  ) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 12 : 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 14
                        : isTablet
                        ? 16
                        : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: isSmall
                        ? 12
                        : isTablet
                        ? 14
                        : 13,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: primaryColor,
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Icon(
                Icons.logout_rounded,
                color: const Color(0xFFEF4444),
                size: 24,
              ),
              SizedBox(width: 12),
              Text(
                "Logout",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textPrimary,
                ),
              ),
            ],
          ),
          content: Text(
            "Are you sure you want to logout?",
            style: TextStyle(fontSize: 16, color: textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                "Cancel",
                style: TextStyle(
                  fontSize: 16,
                  color: textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                // Perform logout
                Navigator.of(context).pop();
                // Navigate to login screen
              },
              child: Text(
                "Logout",
                style: TextStyle(
                  fontSize: 16,
                  color: const Color(0xFFEF4444),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
