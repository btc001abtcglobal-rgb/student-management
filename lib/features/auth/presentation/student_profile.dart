import 'package:flutter/material.dart';

final Color primaryColor = const Color(0xFF013FC2);

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _handleSettingsPress() {
    // Navigate to Settings Screen
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SettingsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: isSmall ? 16 : 20,
              vertical: 16,
            ),
            child: Column(
              children: [
                // Header Section
                _buildHeader(isSmall, isMedium),

                SizedBox(height: isSmall ? 20 : 24),

                // Student Profile Section
                _buildProfileSection(isSmall, isMedium),

                SizedBox(height: isSmall ? 16 : 20),

                // Communication Section
                _buildCommunicationSection(isSmall, isMedium),

                SizedBox(height: isSmall ? 16 : 20),

                // Fee Info Section
                _buildFeeInfoSection(isSmall, isMedium),

                SizedBox(height: isSmall ? 16 : 20),

                // Achievements Section
                _buildAchievementsSection(isSmall, isMedium),

                SizedBox(height: isSmall ? 20 : 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isSmall, bool isMedium) {
    return Column(
      children: [
        // App Bar
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Icon(
                Icons.person_outline_rounded,
                color: primaryColor,
                size: 20,
              ),
            ),
            const Spacer(),
            Text(
              "Profile",
              style: TextStyle(
                fontSize: isSmall ? 20 : 22,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const Spacer(),
            // Settings Button
            GestureDetector(
              onTap: _handleSettingsPress,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: const Icon(
                  Icons.settings_outlined,
                  color: Color(0xFF64748B),
                  size: 20,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: isSmall ? 20 : 24),

        // Student Avatar
        Container(
          width: isSmall ? 80 : 100,
          height: isSmall ? 80 : 100,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [primaryColor, Color(0xFF764ba2)],
            ),
            borderRadius: BorderRadius.circular(isSmall ? 25 : 30),
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: const Icon(Icons.person, color: Colors.white, size: 40),
        ),

        SizedBox(height: isSmall ? 12 : 16),

        // Student Name
        Text(
          "Sarah Johnson",
          style: TextStyle(
            fontSize: isSmall ? 20 : 24,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E293B),
          ),
        ),

        SizedBox(height: 4),

        // Student Class
        Text(
          "Grade 10 • Roll No: 15",
          style: TextStyle(
            fontSize: isSmall ? 14 : 15,
            color: const Color(0xFF64748B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileSection(bool isSmall, bool isMedium) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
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
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.person_rounded,
                  color: primaryColor,
                  size: 18,
                ),
              ),
              SizedBox(width: isSmall ? 8 : 12),
              Text(
                "Student Profile",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isSmall ? 12 : 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Edit",
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: isSmall ? 12 : 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: isSmall ? 16 : 20),

          // Profile Details
          _buildProfileDetail(
            "Address",
            "123 School Street, Education City",
            Icons.location_on_outlined,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildProfileDetail(
            "Emergency Contact",
            "+1 (555) 123-4567",
            Icons.phone_outlined,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildProfileDetail("Blood Group", "O+", Icons.favorite_outline),
          SizedBox(height: isSmall ? 12 : 16),
          _buildProfileDetail(
            "Student ID",
            "STU-2024-0015",
            Icons.badge_outlined,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileDetail(String title, String value, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF64748B), size: 18),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF1E293B),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCommunicationSection(bool isSmall, bool isMedium) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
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
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.message_outlined,
                  color: Color(0xFF10B981),
                  size: 18,
                ),
              ),
              SizedBox(width: isSmall ? 8 : 12),
              Text(
                "Messages & Notifications",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),

          SizedBox(height: isSmall ? 16 : 20),

          // Messages List
          _buildMessageItem(
            "Math Test Reminder",
            "Annual math test scheduled for next Monday. Please prepare chapters 5-8.",
            "2 hours ago",
            Icons.calendar_today_outlined,
            primaryColor,
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildMessageItem(
            "Science Project",
            "Science fair project submission deadline extended to Friday.",
            "1 day ago",
            Icons.science_outlined,
            const Color(0xFF10B981),
          ),
          SizedBox(height: isSmall ? 12 : 16),
          _buildMessageItem(
            "Parent-Teacher Meeting",
            "Quarterly parent-teacher meeting this Saturday at 10 AM.",
            "2 days ago",
            Icons.people_outline,
            const Color(0xFFF59E0B),
          ),

          SizedBox(height: isSmall ? 16 : 20),

          // View All Button
          Container(
            width: double.infinity,
            height: isSmall ? 44 : 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Center(
              child: Text(
                "View All Messages",
                style: TextStyle(
                  color: primaryColor,
                  fontSize: isSmall ? 14 : 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageItem(
    String title,
    String message,
    String time,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748B),
                    height: 1.4,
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

  Widget _buildFeeInfoSection(bool isSmall, bool isMedium) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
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
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.receipt_long_outlined,
                  color: Color(0xFFF59E0B),
                  size: 18,
                ),
              ),
              SizedBox(width: isSmall ? 8 : 12),
              Text(
                "Fee Information",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),

          SizedBox(height: isSmall ? 16 : 20),

          // Fee Status
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  primaryColor.withOpacity(0.1),
                  const Color(0xFF764ba2).withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 20),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Current Status",
                        style: TextStyle(
                          fontSize: isSmall ? 13 : 14,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "Fees Paid - Q1 2024",
                        style: TextStyle(
                          fontSize: isSmall ? 16 : 17,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: isSmall ? 16 : 20),

          // Fee History
          _buildFeeHistoryItem("Q1 2024", "\$450.00", "Paid", true),
          SizedBox(height: 12),
          _buildFeeHistoryItem("Q4 2023", "\$450.00", "Paid", true),
          SizedBox(height: 12),
          _buildFeeHistoryItem("Q3 2023", "\$450.00", "Paid", true),

          SizedBox(height: isSmall ? 16 : 20),

          // Download Button
          Container(
            width: double.infinity,
            height: isSmall ? 44 : 48,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.download_outlined,
                  color: Colors.white,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  "Download Receipts",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeeHistoryItem(
    String period,
    String amount,
    String status,
    bool isPaid,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isPaid
                  ? const Color(0xFF10B981).withOpacity(0.1)
                  : const Color(0xFFEF4444).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isPaid ? Icons.receipt_outlined : Icons.pending_outlined,
              color: isPaid ? const Color(0xFF10B981) : const Color(0xFFEF4444),
              size: 18,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  period,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E293B),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  amount,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isPaid
                  ? const Color(0xFF10B981).withOpacity(0.1)
                  : const Color(0xFFEF4444).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: isPaid
                    ? const Color(0xFF10B981)
                    : const Color(0xFFEF4444),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection(bool isSmall, bool isMedium) {
    final List<Map<String, dynamic>> achievements = [
      {
        'title': 'Math Olympiad',
        'type': 'Gold Medal',
        'icon': Icons.emoji_events_outlined,
        'color': const Color(0xFFF59E0B),
      },
      {
        'title': 'Science Fair',
        'type': '1st Prize',
        'icon': Icons.science_outlined,
        'color': const Color(0xFF10B981),
      },
      {
        'title': 'Sports Day',
        'type': 'Champion',
        'icon': Icons.sports_baseball_outlined,
        'color': const Color(0xFFEF4444),
      },
      {
        'title': 'Art Competition',
        'type': 'Special Mention',
        'icon': Icons.palette_outlined,
        'color': const Color(0xFF8B5CF6),
      },
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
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
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF8B5CF6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.emoji_events_outlined,
                  color: Color(0xFF8B5CF6),
                  size: 18,
                ),
              ),
              SizedBox(width: isSmall ? 8 : 12),
              Text(
                "Achievements & Certificates",
                style: TextStyle(
                  fontSize: isSmall ? 16 : 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),

          SizedBox(height: isSmall ? 16 : 20),

          // Achievements Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: isSmall ? 12 : 16,
              mainAxisSpacing: isSmall ? 12 : 16,
              childAspectRatio: 1.2,
            ),
            itemCount: achievements.length,
            itemBuilder: (context, index) {
              final achievement = achievements[index];
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: achievement['color'].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: achievement['color'].withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: achievement['color'].withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        achievement['icon'],
                        color: achievement['color'],
                        size: 20,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      achievement['title'],
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E293B),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    Text(
                      achievement['type'],
                      style: TextStyle(
                        fontSize: 12,
                        color: achievement['color'],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          SizedBox(height: isSmall ? 16 : 20),

          // Upload Certificate Button
          Container(
            width: double.infinity,
            height: isSmall ? 44 : 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_circle_outline, color: primaryColor, size: 18),
                SizedBox(width: 8),
                Text(
                  "Upload Certificate",
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Settings Screen
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _biometricEnabled = false;
  bool _darkModeEnabled = false;

  void _handleBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: isSmall ? 16 : 20,
              vertical: 16,
            ),
            child: Column(
              children: [
                // Header
                Row(
                  children: [
                    GestureDetector(
                      onTap: _handleBack,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: Color(0xFF64748B),
                          size: 20,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      "Settings",
                      style: TextStyle(
                        fontSize: isSmall ? 20 : 22,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 40), // For balance
                  ],
                ),

                SizedBox(height: isSmall ? 24 : 32),

                // Settings Options
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(isSmall ? 16 : 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildSettingsOption(
                        "Notifications",
                        "Receive app notifications",
                        Icons.notifications_outlined,
                        primaryColor,
                        _notificationsEnabled,
                        (value) {
                          setState(() {
                            _notificationsEnabled = value;
                          });
                        },
                      ),
                      SizedBox(height: isSmall ? 16 : 20),
                      _buildSettingsOption(
                        "Biometric Login",
                        "Use fingerprint or face ID",
                        Icons.fingerprint_outlined,
                        const Color(0xFF10B981),
                        _biometricEnabled,
                        (value) {
                          setState(() {
                            _biometricEnabled = value;
                          });
                        },
                      ),
                      SizedBox(height: isSmall ? 16 : 20),
                      _buildSettingsOption(
                        "Dark Mode",
                        "Switch to dark theme",
                        Icons.dark_mode_outlined,
                        const Color(0xFF8B5CF6),
                        _darkModeEnabled,
                        (value) {
                          setState(() {
                            _darkModeEnabled = value;
                          });
                        },
                      ),
                      SizedBox(height: isSmall ? 16 : 20),
                      _buildSettingsItem(
                        "Language",
                        "English",
                        Icons.language_outlined,
                        const Color(0xFFF59E0B),
                        onTap: () {
                          // Handle language change
                        },
                      ),
                      SizedBox(height: isSmall ? 16 : 20),
                      _buildSettingsItem(
                        "Privacy Policy",
                        "View our privacy policy",
                        Icons.privacy_tip_outlined,
                        const Color(0xFFEF4444),
                        onTap: () {
                          // Handle privacy policy
                        },
                      ),
                      SizedBox(height: isSmall ? 16 : 20),
                      _buildSettingsItem(
                        "Help & Support",
                        "Get help and support",
                        Icons.help_outline,
                        const Color(0xFF64748B),
                        onTap: () {
                          // Handle help & support
                        },
                      ),
                      SizedBox(height: isSmall ? 16 : 20),
                      _buildSettingsItem(
                        "About",
                        "App version 2.1.0",
                        Icons.info_outlined,
                        primaryColor,
                        onTap: () {
                          // Handle about
                        },
                      ),
                    ],
                  ),
                ),

                SizedBox(height: isSmall ? 24 : 32),

                // Logout Button
                Container(
                  width: double.infinity,
                  height: isSmall ? 50 : 54,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFFECACA)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.logout_outlined,
                        color: Color(0xFFDC2626),
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Logout",
                        style: TextStyle(
                          color: const Color(0xFFDC2626),
                          fontSize: isSmall ? 15 : 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsOption(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    bool value,
    Function(bool) onChanged,
  ) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E293B),
                ),
              ),
              SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
        Switch(value: value, onChanged: onChanged, activeThumbColor: primaryColor),
      ],
    );
  }

  Widget _buildSettingsItem(
    String title,
    String subtitle,
    IconData icon,
    Color color, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E293B),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: Color(0xFF94A3B8),
            size: 20,
          ),
        ],
      ),
    );
  }
}
