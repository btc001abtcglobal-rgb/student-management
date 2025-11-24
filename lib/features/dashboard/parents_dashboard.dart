import 'package:flutter/material.dart';

import 'package:student_management/features/navigation/parent/parent_nav_controller.dart';

class ParentDashboardScreen extends StatefulWidget {
  const ParentDashboardScreen({super.key});

  @override
  State<ParentDashboardScreen> createState() => _ParentDashboardScreenState();
}

class _ParentDashboardScreenState extends State<ParentDashboardScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color secondaryColor = const Color(0xFF6366F1);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;

  final ParentNavController _navController = ParentNavController();
  final String _selectedStudent = 'Emma Johnson';
  final List<String> _students = ['Emma Johnson', 'Noah Johnson'];
  bool _showAIOptions = false;

  // Notification data for parent
  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'Homework Submitted',
      'message': 'Emma submitted Math homework',
      'time': '10 min ago',
      'icon': Icons.assignment_rounded,
      'color': Color(0xFFF59E0B),
      'isRead': false,
    },
    {
      'title': 'Attendance Update',
      'message': 'Emma was present today',
      'time': '1 hour ago',
      'icon': Icons.verified_user_rounded,
      'color': Color(0xFF013FC2),
      'isRead': false,
    },
    {
      'title': 'Exam Result Published',
      'message': 'Science test results available',
      'time': '2 hours ago',
      'icon': Icons.grade_rounded,
      'color': Color(0xFF10B981),
      'isRead': true,
    },
    {
      'title': 'Parent-Teacher Meeting',
      'message': 'Scheduled for next week',
      'time': '5 hours ago',
      'icon': Icons.people_rounded,
      'color': Color(0xFF8B5CF6),
      'isRead': true,
    },
    {
      'title': 'Fee Payment Reminder',
      'message': 'School fees due by Feb 20th',
      'time': '1 day ago',
      'icon': Icons.payment_rounded,
      'color': Color(0xFFEF4444),
      'isRead': true,
    },
  ];

  @override
  void dispose() {
    _navController.dispose();
    super.dispose();
  }

  // AI FAB Methods - Same as teacher dashboard
  void _toggleAIOptions() {
    setState(() {
      _showAIOptions = !_showAIOptions;
    });
  }

  void _askAIQuestion() {
    _hideAIOptions();
    _showAIChatDialog();
  }

  void _getProgressInsights() {
    _hideAIOptions();
    _showAIDialog(
      'Progress Insights',
      'I\'ll analyze your child\'s performance and provide detailed insights!',
    );
  }

  void _getStudyTips() {
    _hideAIOptions();
    _showAIDialog(
      'Study Tips',
      'Let me suggest personalized study strategies for your child!',
    );
  }

  void _hideAIOptions() {
    setState(() {
      _showAIOptions = false;
    });
  }

  void _showAIChatDialog() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxWidth: 500,
              maxHeight: MediaQuery.of(context).size.height * 0.7,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 32,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.family_restroom_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AI Parent Assistant',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'How can I help with your child\'s education?',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.close_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),

                // Chat Area
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // AI Message
                        _buildAIMessage(
                          'Hello! I\'m your AI parent assistant. I can help you with:\n\n• Understanding your child\'s progress\n• Study tips and strategies\n• Homework assistance guidance\n• Communication with teachers\n• Educational resource recommendations',
                        ),
                        const Spacer(),

                        // Input Area
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText:
                                        "Ask me about your child's education...",
                                    hintStyle: const TextStyle(
                                      color: Color(0xFF94A3B8),
                                    ),
                                    border: InputBorder.none,
                                  ),
                                  maxLines: null,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: primaryColor,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(
                                  Icons.send_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAIMessage(String message) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.family_restroom_rounded,
              color: primaryColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                message,
                style: const TextStyle(
                  color: Color(0xFF1E293B),
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAIDialog(String title, String message) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 400),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 32,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.auto_awesome_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Content
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(
                          Icons.family_restroom_rounded,
                          color: primaryColor,
                          size: 40,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        message,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xFF64748B),
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                side: BorderSide(color: primaryColor),
                              ),
                              child: Text(
                                'Cancel',
                                style: TextStyle(
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => Navigator.pop(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryColor,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Continue',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // NOTIFICATION POPUP METHOD - Same as teacher dashboard
  void _showNotificationsPopup(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isTablet = size.width > 600;

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.all(isSmall ? 16 : 20),
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxWidth: isTablet ? 500 : double.infinity,
              maxHeight: size.height * 0.8,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 32,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  padding: EdgeInsets.all(isSmall ? 20 : 24),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.notifications_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Notifications',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isSmall ? 18 : 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${notifications.where((n) => !n['isRead']).length} unread messages',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: isSmall ? 13 : 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.close_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),

                // Notifications List
                Expanded(
                  child: notifications.isEmpty
                      ? _buildEmptyNotifications(isSmall)
                      : ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: notifications.length,
                          itemBuilder: (context, index) {
                            final notification = notifications[index];
                            return _buildNotificationItem(
                              notification,
                              isSmall,
                              index == notifications.length - 1,
                            );
                          },
                        ),
                ),

                // Footer
                Container(
                  padding: EdgeInsets.all(isSmall ? 16 : 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Swipe to dismiss',
                          style: TextStyle(
                            color: const Color(0xFF64748B),
                            fontSize: isSmall ? 12 : 13,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Mark all as read',
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: isSmall ? 12 : 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // EMPTY NOTIFICATIONS WIDGET - Same as teacher dashboard
  Widget _buildEmptyNotifications(bool isSmall) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(isSmall ? 40 : 60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: isSmall ? 80 : 100,
              height: isSmall ? 80 : 100,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.notifications_off_rounded,
                color: const Color(0xFF94A3B8),
                size: isSmall ? 40 : 50,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'No Notifications',
              style: TextStyle(
                fontSize: isSmall ? 16 : 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You\'re all caught up!',
              style: TextStyle(
                fontSize: isSmall ? 13 : 14,
                color: const Color(0xFF64748B),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // NOTIFICATION ITEM WIDGET - Same as teacher dashboard
  Widget _buildNotificationItem(
    Map<String, dynamic> notification,
    bool isSmall,
    bool isLast,
  ) {
    return Container(
      margin: EdgeInsets.only(
        left: isSmall ? 16 : 20,
        right: isSmall ? 16 : 20,
        top: isSmall ? 12 : 16,
        bottom: isLast ? (isSmall ? 12 : 16) : 0,
      ),
      padding: EdgeInsets.all(isSmall ? 14 : 16),
      decoration: BoxDecoration(
        color: notification['isRead']
            ? const Color(0xFFF8FAFC)
            : primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: notification['isRead']
              ? const Color(0xFFE2E8F0)
              : primaryColor.withOpacity(0.2),
          width: notification['isRead'] ? 1 : 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: notification['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              notification['icon'],
              color: notification['color'],
              size: isSmall ? 18 : 20,
            ),
          ),
          const SizedBox(width: 12),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        notification['title'],
                        style: TextStyle(
                          fontSize: isSmall ? 14 : 15,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E293B),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (!notification['isRead'])
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  notification['message'],
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: isSmall ? 12 : 14,
                      color: const Color(0xFF94A3B8),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      notification['time'],
                      style: TextStyle(
                        fontSize: isSmall ? 11 : 12,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                    const Spacer(),
                    if (notification['isRead'])
                      Text(
                        'Read',
                        style: TextStyle(
                          fontSize: isSmall ? 11 : 12,
                          color: const Color(0xFF10B981),
                          fontWeight: FontWeight.w600,
                        ),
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;
    final isLarge = size.width > 600;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Header - Same structure as teacher dashboard
                _buildHeader(isSmall, isMedium),

                // Main Content
                Expanded(
                  child: CustomScrollView(
                    physics: const BouncingScrollPhysics(),
                    slivers: [
                      // Student Profile Card - Added from old code
                      _buildStudentProfileCard(isSmall, isMedium),

                      // Stats Overview - Same as teacher dashboard
                      _buildStatsOverview(isSmall, isMedium),

                      // Quick Actions - Same as teacher dashboard
                      _buildQuickActions(isSmall, isMedium),

                      // Today's Schedule
                      _buildTodaysSchedule(isSmall, isMedium),

                      // Recent Activities - Same as teacher dashboard
                      _buildRecentActivities(isSmall, isMedium),

                      // Bottom Padding
                      const SliverToBoxAdapter(child: SizedBox(height: 80)),
                    ],
                  ),
                ),
              ],
            ),

            // AI Floating Action Button with Options - Same as teacher dashboard
            _buildAIFloatingActionButton(),
          ],
        ),
      ),
    );
  }

  // STUDENT PROFILE CARD - From your old code
  Widget _buildStudentProfileCard(bool isSmall, bool isMedium) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        20,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(isSmall ? 20 : 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [primaryColor, secondaryColor],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.3),
                blurRadius: 25,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              // Student Photo
              Container(
                width: isSmall ? 70 : 80,
                height: isSmall ? 70 : 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=150&h=150&fit=crop&crop=face',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: isSmall ? 16 : 20),

              // Student Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Emma Johnson',
                      style: TextStyle(
                        fontSize: isSmall ? 18 : 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Class 8A • Roll No: 015',
                      style: TextStyle(
                        fontSize: isSmall ? 13 : 14,
                        color: Colors.white.withOpacity(0.9),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: isSmall ? 12 : 16),
                    Row(
                      children: [
                        // View Profile Button
                        GestureDetector(
                          onTap: () {
                            // Navigate to profile
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'View Profile',
                                  style: TextStyle(
                                    fontSize: isSmall ? 12 : 13,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Colors.white,
                                  size: 14,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        // QR Code Icon
                        Container(
                          width: isSmall ? 44 : 48,
                          height: isSmall ? 44 : 48,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            Icons.qr_code_rounded,
                            color: Colors.white,
                            size: isSmall ? 20 : 24,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // AI FLOATING ACTION BUTTON - Same as teacher dashboard
  Widget _buildAIFloatingActionButton() {
    return Positioned(
      bottom: 20,
      right: 20,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // AI Options Menu
          if (_showAIOptions) ...[
            _buildAIOptionButton(
              icon: Icons.chat_rounded,
              label: 'Ask AI',
              onTap: _askAIQuestion,
              delay: 3,
            ),
            const SizedBox(height: 12),
            _buildAIOptionButton(
              icon: Icons.insights_rounded,
              label: 'Progress',
              onTap: _getProgressInsights,
              delay: 2,
            ),
            const SizedBox(height: 12),
            _buildAIOptionButton(
              icon: Icons.school_rounded,
              label: 'Study Tips',
              onTap: _getStudyTips,
              delay: 1,
            ),
            const SizedBox(height: 20),
          ],

          // Main AI FAB
          GestureDetector(
            onTap: _toggleAIOptions,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.4),
                    blurRadius: _showAIOptions ? 20 : 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: AnimatedRotation(
                duration: const Duration(milliseconds: 300),
                turns: _showAIOptions ? 0.125 : 0,
                child: Icon(
                  _showAIOptions
                      ? Icons.close_rounded
                      : Icons.family_restroom_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIOptionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required int delay,
  }) {
    return AnimatedOpacity(
      duration: Duration(milliseconds: 200 + (delay * 100)),
      opacity: _showAIOptions ? 1 : 0,
      child: AnimatedSlide(
        duration: Duration(milliseconds: 200 + (delay * 100)),
        offset: _showAIOptions ? Offset.zero : const Offset(0, 1),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: primaryColor, size: 20),
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // HEADER - Same structure as teacher dashboard
  Widget _buildHeader(bool isSmall, bool isMedium) {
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
          // Student Info (replaces teacher name)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Good Morning!",
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Parent Dashboard",
                  style: TextStyle(
                    fontSize: isSmall ? 17 : 19,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E293B),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Notification Icon
          _iconButton(
            icon: Icons.notifications_none_rounded,
            isSmall: isSmall,
            onTap: () => _showNotificationsPopup(context),
          ),

          const SizedBox(width: 10),

          // Chat Icon
          _iconButton(
            icon: Icons.chat_bubble_outline_rounded,
            isSmall: isSmall,
            onTap: () {
              // Navigate to Parent Chat Screen
            },
          ),
        ],
      ),
    );
  }

  // ICON BUTTON - Same as teacher dashboard
  Widget _iconButton({
    required IconData icon,
    required bool isSmall,
    required VoidCallback onTap,
  }) {
    return Container(
      width: isSmall ? 44 : 48,
      height: isSmall ? 44 : 48,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: IconButton(
        icon: Icon(
          icon,
          color: const Color(0xFF475569),
          size: isSmall ? 20 : 22,
        ),
        onPressed: onTap,
      ),
    );
  }

  // STATS OVERVIEW - Same structure as teacher dashboard
  Widget _buildStatsOverview(bool isSmall, bool isMedium) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          children: [
            // Header
            Row(
              children: [
                Text(
                  "Today's Overview",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Today',
                    style: TextStyle(
                      fontSize: isSmall ? 12 : 13,
                      color: primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Stats Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
              children: [
                _buildStatCard(
                  'Attendance',
                  '95%',
                  Icons.verified_user_rounded,
                  primaryColor,
                  'Present today',
                  isSmall,
                ),
                _buildStatCard(
                  'Homework',
                  '3',
                  Icons.assignment_rounded,
                  const Color(0xFFF59E0B),
                  'Pending tasks',
                  isSmall,
                ),
                _buildStatCard(
                  'Performance',
                  '88%',
                  Icons.trending_up_rounded,
                  const Color(0xFF10B981),
                  'Average score',
                  isSmall,
                ),
                _buildStatCard(
                  'Messages',
                  '5',
                  Icons.message_rounded,
                  const Color(0xFFEC4899),
                  'From teachers',
                  isSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String subtitle,
    bool isSmall,
  ) {
    return Container(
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
          children: [
            // Icon and Title
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: isSmall ? 18 : 20),
                ),
                const Spacer(),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isSmall ? 16 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Title
            Text(
              title,
              style: TextStyle(
                fontSize: isSmall ? 14 : 15,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 4),

            // Subtitle
            Text(
              subtitle,
              style: TextStyle(
                fontSize: isSmall ? 11 : 12,
                color: const Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // QUICK ACTIONS - Same structure as teacher dashboard
  Widget _buildQuickActions(bool isSmall, bool isMedium) {
    final actions = [
      {
        'icon': Icons.assignment_rounded,
        'label': 'Homework',
        'color': const Color(0xFFF59E0B),
      },
      {
        'icon': Icons.grade_rounded,
        'label': 'Results',
        'color': const Color(0xFF10B981),
      },
      {
        'icon': Icons.schedule_rounded,
        'label': 'Schedule',
        'color': primaryColor,
      },
      {
        'icon': Icons.people_rounded,
        'label': 'Teachers',
        'color': const Color(0xFF6366F1),
      },
      {
        'icon': Icons.payment_rounded,
        'label': 'Fees',
        'color': const Color(0xFFEC4899),
      },
      {
        'icon': Icons.calendar_today_rounded,
        'label': 'Events',
        'color': const Color(0xFF8B5CF6),
      },
    ];

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Quick Actions",
              style: TextStyle(
                fontSize: isSmall ? 18 : 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 16),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
              children: actions.map((action) {
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: (action['color'] as Color).withOpacity(
                                0.1,
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              action['icon'] as IconData,
                              color: action['color'] as Color,
                              size: isSmall ? 22 : 24,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            action['label'] as String,
                            style: TextStyle(
                              fontSize: isSmall ? 11 : 12,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E293B),
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // TODAY'S SCHEDULE - Adapted for parent view
  Widget _buildTodaysSchedule(bool isSmall, bool isMedium) {
    final schedule = [
      {
        'time': '08:00',
        'subject': 'Mathematics',
        'class': 'Class 8A',
        'room': 'Room 301',
        'type': 'Lecture',
        'isCurrent': false,
      },
      {
        'time': '09:00',
        'subject': 'Science',
        'class': 'Class 8A',
        'room': 'Lab 2',
        'type': 'Practical',
        'isCurrent': true,
      },
      {
        'time': '10:30',
        'subject': 'English',
        'class': 'Class 8A',
        'room': 'Room 205',
        'type': 'Lecture',
        'isCurrent': false,
      },
      {
        'time': '11:30',
        'subject': 'Social Studies',
        'class': 'Class 8A',
        'room': 'Room 301',
        'type': 'Lecture',
        'isCurrent': false,
      },
    ];

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Today's Schedule",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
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

            ...schedule.map((classItem) {
              final isCurrent = classItem['isCurrent'] as bool;
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: BorderRadius.circular(16),
                  border: isCurrent
                      ? Border.all(color: primaryColor.withOpacity(0.3))
                      : null,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Time
                    Container(
                      width: 60,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: isCurrent
                            ? primaryColor.withOpacity(0.1)
                            : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Text(
                            classItem['time'] as String,
                            style: TextStyle(
                              fontSize: isSmall ? 13 : 14,
                              fontWeight: FontWeight.bold,
                              color: isCurrent
                                  ? primaryColor
                                  : const Color(0xFF1E293B),
                            ),
                          ),
                          Text(
                            '45 min',
                            style: TextStyle(
                              fontSize: isSmall ? 10 : 11,
                              color: isCurrent
                                  ? primaryColor.withOpacity(0.8)
                                  : const Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Class Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                classItem['subject'] as String,
                                style: TextStyle(
                                  fontSize: isSmall ? 15 : 16,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF1E293B),
                                ),
                              ),
                              if (isCurrent) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: primaryColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'NOW',
                                    style: TextStyle(
                                      fontSize: isSmall ? 10 : 11,
                                      color: primaryColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${classItem['class']} • ${classItem['room']}',
                            style: TextStyle(
                              fontSize: isSmall ? 12 : 13,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              classItem['type'] as String,
                              style: TextStyle(
                                fontSize: isSmall ? 10 : 11,
                                color: const Color(0xFF64748B),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Action Button
                    IconButton(
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: isSmall ? 16 : 18,
                        color: const Color(0xFF94A3B8),
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // RECENT ACTIVITIES - Same structure as teacher dashboard
  Widget _buildRecentActivities(bool isSmall, bool isMedium) {
    final activities = [
      {
        'type': 'homework',
        'title': 'Math Homework Submitted',
        'description': 'Algebra assignment completed',
        'time': '2 hours ago',
        'color': const Color(0xFFF59E0B),
      },
      {
        'type': 'attendance',
        'title': 'Attendance Marked',
        'description': 'Present for all classes today',
        'time': '4 hours ago',
        'color': const Color(0xFF10B981),
      },
      {
        'type': 'result',
        'title': 'Science Test Result',
        'description': 'Scored 85% - Great improvement!',
        'time': '1 day ago',
        'color': primaryColor,
      },
      {
        'type': 'announcement',
        'title': 'Sports Day Announcement',
        'description': 'Annual sports day next week',
        'time': '2 days ago',
        'color': const Color(0xFFEC4899),
      },
    ];

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        16,
        isSmall ? 20 : 24,
        16,
      ),
      sliver: SliverToBoxAdapter(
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
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const Spacer(),
                Text(
                  'See All',
                  style: TextStyle(
                    fontSize: isSmall ? 13 : 14,
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            ...activities.map((activity) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Icon
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: (activity['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        _getActivityIcon(activity['type'] as String),
                        color: activity['color'] as Color,
                        size: isSmall ? 18 : 20,
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity['title'] as String,
                            style: TextStyle(
                              fontSize: isSmall ? 14 : 15,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E293B),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            activity['description'] as String,
                            style: TextStyle(
                              fontSize: isSmall ? 12 : 13,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            activity['time'] as String,
                            style: TextStyle(
                              fontSize: isSmall ? 10 : 11,
                              color: const Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  IconData _getActivityIcon(String type) {
    switch (type) {
      case 'homework':
        return Icons.assignment_rounded;
      case 'attendance':
        return Icons.verified_user_rounded;
      case 'result':
        return Icons.grade_rounded;
      case 'announcement':
        return Icons.announcement_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }
}
