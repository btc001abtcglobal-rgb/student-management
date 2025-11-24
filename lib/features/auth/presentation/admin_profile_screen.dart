import 'package:flutter/material.dart';

class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() => _AdminProfileScreenState();
}

class _AdminProfileScreenState extends State<AdminProfileScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final Color textPrimary = const Color(0xFF1E293B);
  final Color textSecondary = const Color(0xFF64748B);
  final Color successColor = const Color(0xFF10B981);
  final Color warningColor = const Color(0xFFF59E0B);
  final Color errorColor = const Color(0xFFEF4444);

  // Admin profile data
  final Map<String, dynamic> _adminProfile = {
    'name': 'Dr. Rajesh Kumar',
    'email': 'rajesh.kumar@schooldomain.com',
    'phone': '+91 9876543210',
    'position': 'Principal & Administrator',
    'employeeId': 'ADM2024001',
    'joinDate': 'March 15, 2020',
    'department': 'Administration',
    'address': '123 School Street, Education Nagar, Mumbai - 400001',
  };

  // Profile statistics
  final Map<String, dynamic> _profileStats = {
    'yearsService': '4+',
    'managedStudents': '2,500+',
    'totalStaff': '85',
    'satisfactionRate': '96%',
  };

  // Quick actions
  final List<Map<String, dynamic>> _quickActions = [
    {
      'title': 'Edit Profile',
      'icon': Icons.edit_rounded,
      'color': Color(0xFF013FC2),
    },
    {
      'title': 'Change Password',
      'icon': Icons.lock_rounded,
      'color': Color(0xFF10B981),
    },
    {
      'title': 'System Settings',
      'icon': Icons.settings_rounded,
      'color': Color(0xFF8B5CF6),
    },
    {
      'title': 'Backup Data',
      'icon': Icons.backup_rounded,
      'color': Color(0xFFF59E0B),
    },
  ];

  // Recent activities
  final List<Map<String, dynamic>> _recentActivities = [
    {
      'action': 'Password Changed',
      'description': 'You updated your account password',
      'time': '2 hours ago',
      'icon': Icons.lock_rounded,
      'color': Color(0xFF10B981),
    },
    {
      'action': 'Profile Updated',
      'description': 'You updated your contact information',
      'time': '1 day ago',
      'icon': Icons.person_rounded,
      'color': Color(0xFF013FC2),
    },
    {
      'action': 'System Login',
      'description': 'Logged in from new device',
      'time': '2 days ago',
      'icon': Icons.computer_rounded,
      'color': Color(0xFF8B5CF6),
    },
    {
      'action': 'Data Export',
      'description': 'Exported student records',
      'time': '1 week ago',
      'icon': Icons.file_download_rounded,
      'color': Color(0xFFF59E0B),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(isSmall),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Profile Card
                    _buildProfileCard(isSmall),

                    // Statistics
                    _buildStatistics(isSmall),

                    // Quick Actions
                    _buildQuickActions(isSmall),

                    // Recent Activities
                    _buildRecentActivities(isSmall),

                    // Logout Button
                    _buildLogoutButton(isSmall),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isSmall) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 20 : 24,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Back Button
          Container(
            width: isSmall ? 44 : 48,
            height: isSmall ? 44 : 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back_rounded,
                color: const Color(0xFF475569),
                size: isSmall ? 20 : 22,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          const SizedBox(width: 16),

          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Admin Profile",
                  style: TextStyle(
                    fontSize: isSmall ? 17 : 19,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                Text(
                  "Manage your account & settings",
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Notification Icon
          Container(
            width: isSmall ? 44 : 48,
            height: isSmall ? 44 : 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconButton(
              icon: Icon(
                Icons.notifications_none_rounded,
                color: const Color(0xFF475569),
                size: isSmall ? 20 : 22,
              ),
              onPressed: _showNotifications,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(bool isSmall) {
    return Padding(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      child: Container(
        padding: EdgeInsets.all(isSmall ? 20 : 24),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Profile Image and Basic Info
            Row(
              children: [
                // Profile Image
                Container(
                  width: isSmall ? 80 : 100,
                  height: isSmall ? 80 : 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&h=200&fit=crop&crop=face',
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
                        _adminProfile['name'],
                        style: TextStyle(
                          fontSize: isSmall ? 18 : 20,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _adminProfile['position'],
                        style: TextStyle(
                          fontSize: isSmall ? 14 : 15,
                          color: primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.workspace_premium_rounded,
                            color: warningColor,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Verified Administrator',
                            style: TextStyle(
                              fontSize: isSmall ? 12 : 13,
                              color: textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Contact Information
            _buildInfoRow(
              Icons.email_rounded,
              'Email',
              _adminProfile['email'],
              isSmall,
            ),
            _buildInfoRow(
              Icons.phone_rounded,
              'Phone',
              _adminProfile['phone'],
              isSmall,
            ),
            _buildInfoRow(
              Icons.work_rounded,
              'Employee ID',
              _adminProfile['employeeId'],
              isSmall,
            ),
            _buildInfoRow(
              Icons.calendar_today_rounded,
              'Join Date',
              _adminProfile['joinDate'],
              isSmall,
            ),
            _buildInfoRow(
              Icons.business_rounded,
              'Department',
              _adminProfile['department'],
              isSmall,
            ),
            _buildInfoRow(
              Icons.location_on_rounded,
              'Address',
              _adminProfile['address'],
              isSmall,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value,
    bool isSmall, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: primaryColor, size: 16),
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
                    color: textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    color: textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: maxLines,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics(bool isSmall) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 20),
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem(
              'Years of Service',
              _profileStats['yearsService'],
              Icons.work_history_rounded,
              primaryColor,
              isSmall,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatItem(
              'Students Managed',
              _profileStats['managedStudents'],
              Icons.people_alt_rounded,
              successColor,
              isSmall,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatItem(
              'Staff Members',
              _profileStats['totalStaff'],
              Icons.school_rounded,
              warningColor,
              isSmall,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatItem(
              'Satisfaction Rate',
              _profileStats['satisfactionRate'],
              Icons.star_rounded,
              errorColor,
              isSmall,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    String title,
    String value,
    IconData icon,
    Color color,
    bool isSmall,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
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
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: isSmall ? 16 : 18),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: isSmall ? 14 : 16,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: isSmall ? 10 : 11,
              color: textSecondary,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(bool isSmall) {
    return Padding(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Quick Actions",
            style: TextStyle(
              fontSize: isSmall ? 18 : 20,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 16),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.8,
            children: _quickActions.map((action) {
              return _buildActionCard(action, isSmall);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(Map<String, dynamic> action, bool isSmall) {
    return GestureDetector(
      onTap: () => _handleAction(action['title']),
      child: Container(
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
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: action['color'].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(action['icon'], color: action['color'], size: 20),
              ),
              Text(
                action['title'],
                style: TextStyle(
                  fontSize: isSmall ? 13 : 14,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivities(bool isSmall) {
    return Padding(
      padding: EdgeInsets.all(isSmall ? 16 : 20),
      child: Container(
        padding: EdgeInsets.all(isSmall ? 16 : 20),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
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
                Text(
                  "Recent Activities",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: textPrimary,
                  ),
                ),
                const Spacer(),
                Text(
                  'View All',
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            ..._recentActivities.map((activity) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: _buildActivityItem(activity, isSmall),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(Map<String, dynamic> activity, bool isSmall) {
    Color activityColor = activity['color'];

    return Container(
      padding: EdgeInsets.all(isSmall ? 14 : 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: activityColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              activity['icon'],
              color: activityColor,
              size: isSmall ? 18 : 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity['action'],
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  activity['description'],
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            activity['time'],
            style: TextStyle(fontSize: isSmall ? 11 : 12, color: textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(bool isSmall) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 20),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: errorColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: errorColor.withOpacity(0.3)),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _confirmLogout,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout_rounded, color: errorColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Logout',
                    style: TextStyle(
                      color: errorColor,
                      fontSize: isSmall ? 15 : 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleAction(String action) {
    switch (action) {
      case 'Edit Profile':
        _editProfile();
        break;
      case 'Change Password':
        _changePassword();
        break;
      case 'System Settings':
        _openSystemSettings();
        break;
      case 'Backup Data':
        _backupData();
        break;
    }
  }

  void _editProfile() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Edit Profile')));
  }

  void _changePassword() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Change Password')));
  }

  void _openSystemSettings() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('System Settings')));
  }

  void _backupData() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Backup Data')));
  }

  void _showNotifications() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Notifications')));
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out successfully')),
              );
              // Add your logout logic here
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
