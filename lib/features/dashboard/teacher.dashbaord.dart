import 'package:flutter/material.dart';
import 'package:student_management/features/chat/teacher_chat_list_screen.dart';

class TeacherHomeScreen extends StatefulWidget {
  const TeacherHomeScreen({super.key});

  @override
  State<TeacherHomeScreen> createState() => _TeacherHomeScreenState();
}

class _TeacherHomeScreenState extends State<TeacherHomeScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color secondaryColor = const Color(0xFF6366F1);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;

  int _currentIndex = 0;
  bool _showAIOptions = false;

  // Notification data for teacher
  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'New Assignment Submitted',
      'message': 'Mathematics homework from Class 8A',
      'time': '10 min ago',
      'icon': Icons.assignment_rounded,
      'color': Color(0xFFF59E0B),
      'isRead': false,
    },
    {
      'title': 'Parent Meeting Request',
      'message': 'Mr. Sharma requested a meeting',
      'time': '1 hour ago',
      'icon': Icons.people_rounded,
      'color': Color(0xFF013FC2),
      'isRead': false,
    },
    {
      'title': 'Attendance Alert',
      'message': 'Class 7B attendance below 75%',
      'time': '2 hours ago',
      'icon': Icons.verified_user_rounded,
      'color': Color(0xFF10B981),
      'isRead': true,
    },
    {
      'title': 'Staff Meeting Reminder',
      'message': 'Weekly staff meeting at 3:00 PM',
      'time': '5 hours ago',
      'icon': Icons.meeting_room_rounded,
      'color': Color(0xFF8B5CF6),
      'isRead': true,
    },
    {
      'title': 'Exam Schedule Updated',
      'message': 'Science exam rescheduled to next week',
      'time': '1 day ago',
      'icon': Icons.quiz_rounded,
      'color': Color(0xFFEF4444),
      'isRead': true,
    },
  ];

  // AI FAB Methods
  void _toggleAIOptions() {
    setState(() {
      _showAIOptions = !_showAIOptions;
    });
  }

  void _askAIQuestion() {
    _hideAIOptions();
    _showAIChatDialog();
  }

  void _generateLessonPlan() {
    _hideAIOptions();
    _showAIDialog(
      'Lesson Plan Generator',
      'I\'ll help you create an engaging lesson plan for your next class!',
    );
  }

  void _createAssignment() {
    _hideAIOptions();
    _showAIDialog(
      'Assignment Creator',
      'Let me help you design effective assignments for your students!',
    );
  }

  void _analyzePerformance() {
    _hideAIOptions();
    _showAIDialog(
      'Performance Analytics',
      'Analyzing student performance data to provide insights...',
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
                          Icons.smart_toy_rounded,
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
                              'AI Teaching Assistant',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'How can I help you today?',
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
                          'Hello! I\'m your AI teaching assistant. I can help you with:\n\n• Creating lesson plans\n• Generating assignments\n• Analyzing student performance\n• Answering teaching questions\n• Providing educational resources',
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
                                        "Ask me anything about teaching...",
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
            child: Icon(Icons.smart_toy_rounded, color: primaryColor, size: 20),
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
                          Icons.smart_toy_rounded,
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

  // NOTIFICATION POPUP METHOD - Same as Student Dashboard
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

  // EMPTY NOTIFICATIONS WIDGET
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

  // NOTIFICATION ITEM WIDGET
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
      endDrawer: _buildRightDrawer(isSmall),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Header
                _buildHeader(isSmall, isMedium),

                // Main Content
                Expanded(
                  child: CustomScrollView(
                    physics: const BouncingScrollPhysics(),
                    slivers: [
                      // Stats Overview
                      _buildStatsOverview(isSmall, isMedium),

                      // Quick Actions
                      _buildQuickActions(isSmall, isMedium),

                      // Today's Schedule
                      _buildTodaysSchedule(isSmall, isMedium),

                      // Recent Activities
                      _buildRecentActivities(isSmall, isMedium),

                      // Bottom Padding
                      const SliverToBoxAdapter(child: SizedBox(height: 80)),
                    ],
                  ),
                ),
              ],
            ),

            // AI Floating Action Button with Options
            _buildAIFloatingActionButton(),
          ],
        ),
      ),
    );
  }

  // AI FLOATING ACTION BUTTON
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
              icon: Icons.menu_book_rounded,
              label: 'Lesson Plan',
              onTap: _generateLessonPlan,
              delay: 2,
            ),
            const SizedBox(height: 12),
            _buildAIOptionButton(
              icon: Icons.assignment_rounded,
              label: 'Assignment',
              onTap: _createAssignment,
              delay: 1,
            ),
            const SizedBox(height: 12),
            _buildAIOptionButton(
              icon: Icons.analytics_rounded,
              label: 'Analytics',
              onTap: _analyzePerformance,
              delay: 0,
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
                      : Icons.smart_toy_rounded,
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

  // ... (Keep all your existing methods: _buildRightDrawer, _buildDrawerItem,
  // _buildHeader, _iconButton, _buildStatsOverview, _buildStatCard,
  // _buildQuickActions, _buildTodaysSchedule, _buildRecentActivities,
  // _getActivityIcon exactly as they are in your original code)
  // RIGHT SIDE DRAWER - Same as Student Dashboard
  Widget _buildRightDrawer(bool isSmall) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          bottomLeft: Radius.circular(32),
        ),
      ),
      child: Container(
        color: primaryColor,
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white30, width: 3),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(
                            'https://images.unsplash.com/photo-1566753323558-f4e0952af115?w=150&h=150&fit=crop&crop=face',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 120, // reduce width to make it wrap
                        child: Text(
                          "Ms. Sarah ",
                          maxLines: 2,
                          overflow: TextOverflow.visible,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Text(
                        "Mathematics Teacher",
                        style: TextStyle(fontSize: 13, color: Colors.white70),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                margin: const EdgeInsets.only(top: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    bottomLeft: Radius.circular(32),
                  ),
                ),
                child: ListView(
                  padding: EdgeInsets.all(isSmall ? 16 : 20),
                  children: [
                    _buildDrawerItem(
                      icon: Icons.dashboard_rounded,
                      title: "Dashboard",
                      isSelected: true,
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.assignment_rounded,
                      title: "Assignments",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.schedule_rounded,
                      title: "Schedule",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.grade_rounded,
                      title: "Grades & Marks",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.people_alt_rounded,
                      title: "Students",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.assignment_turned_in_rounded,
                      title: "Attendance",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.library_books_rounded,
                      title: "Study Materials",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.analytics_rounded,
                      title: "Analytics",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.message_rounded,
                      title: "Messages",
                      isSmall: isSmall,
                    ),

                    const SizedBox(height: 20),
                    const Divider(color: Color(0xFFE2E8F0)),
                    const SizedBox(height: 10),

                    _buildDrawerItem(
                      icon: Icons.settings_rounded,
                      title: "Settings",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.help_rounded,
                      title: "Help & Support",
                      isSmall: isSmall,
                    ),
                    _buildDrawerItem(
                      icon: Icons.logout_rounded,
                      title: "Logout",
                      isSmall: isSmall,
                      textColor: const Color(0xFFEF4444),
                      iconColor: const Color(0xFFEF4444),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // DRAWER ITEM - Same as Student Dashboard
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    bool isSelected = false,
    required bool isSmall,
    Color? textColor,
    Color? iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? primaryColor.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: isSelected ? Border.all(color: primaryColor, width: 1.5) : null,
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isSelected
                ? primaryColor
                : (iconColor ?? const Color(0xFF64748B)).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.3),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            icon,
            color: isSelected
                ? Colors.white
                : (iconColor ?? const Color(0xFF64748B)),
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: isSmall ? 15 : 16,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            color: isSelected
                ? primaryColor
                : (textColor ?? const Color(0xFF1E293B)),
          ),
        ),
        onTap: () => Navigator.pop(context),
      ),
    );
  }

  // Update the header to include the menu button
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
          // 🌟 Menu on LEFT
          Builder(
            builder: (context) => _iconButton(
              icon: Icons.menu_rounded,
              isSmall: isSmall,
              onTap: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),

          const SizedBox(width: 16),

          // 🌟 Center Texts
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
                  "Ms. Sarah",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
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

          // 🌟 Notification Icon - UPDATED with notification popup
          _iconButton(
            icon: Icons.notifications_none_rounded,
            isSmall: isSmall,
            onTap: () => _showNotificationsPopup(context),
          ),

          const SizedBox(width: 10),

          // 🌟 Chat Icon - UPDATED
          _iconButton(
            icon: Icons.chat_bubble_outline_rounded,
            isSmall: isSmall,
            onTap: () {
              // Navigate to Teacher Chat List Screen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TeacherChatListScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // 🔥 Clean reusable icon button widget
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

  // Rest of your existing methods remain the same...
  Widget _buildStatsOverview(bool isSmall, bool isMedium) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        isSmall ? 20 : 24,
        24,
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
                  'Classes Today',
                  '5',
                  Icons.school_rounded,
                  primaryColor,
                  '+2 from yesterday',
                  isSmall,
                ),
                _buildStatCard(
                  'Students Present',
                  '142/156',
                  Icons.people_alt_rounded,
                  const Color(0xFF10B981),
                  '91% Attendance',
                  isSmall,
                ),
                _buildStatCard(
                  'Pending Tasks',
                  '8',
                  Icons.assignment_rounded,
                  const Color(0xFFF59E0B),
                  '3 high priority',
                  isSmall,
                ),
                _buildStatCard(
                  'New Messages',
                  '12',
                  Icons.message_rounded,
                  const Color(0xFFEC4899),
                  'From 5 parents',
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

  Widget _buildQuickActions(bool isSmall, bool isMedium) {
    final actions = [
      {
        'icon': Icons.assignment_turned_in_rounded,
        'label': 'Attendance',
        'color': primaryColor,
      },
      {
        'icon': Icons.assignment_add,
        'label': 'Homework',
        'color': const Color(0xFFF59E0B),
      },
      {
        'icon': Icons.grading_rounded,
        'label': 'Marks',
        'color': const Color(0xFF10B981),
      },
      {
        'icon': Icons.library_books_rounded,
        'label': 'Materials',
        'color': const Color(0xFF6366F1),
      },
      {
        'icon': Icons.message_rounded,
        'label': 'Messages',
        'color': const Color(0xFFEC4899),
      },
      {
        'icon': Icons.calendar_today_rounded,
        'label': 'Schedule',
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

  Widget _buildTodaysSchedule(bool isSmall, bool isMedium) {
    final schedule = [
      {
        'time': '08:00',
        'subject': 'Mathematics',
        'class': '7A',
        'room': 'Room 301',
        'type': 'Lecture',
        'isCurrent': false,
      },
      {
        'time': '09:00',
        'subject': 'Science',
        'class': '7B',
        'room': 'Lab 2',
        'type': 'Practical',
        'isCurrent': true,
      },
      {
        'time': '10:30',
        'subject': 'English',
        'class': '8A',
        'room': 'Room 205',
        'type': 'Lecture',
        'isCurrent': false,
      },
      {
        'time': '11:30',
        'subject': 'Mathematics',
        'class': '8B',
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
                            'Class ${classItem['class']} • ${classItem['room']}',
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
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivities(bool isSmall, bool isMedium) {
    final activities = [
      {
        'type': 'homework',
        'title': 'Algebra Homework Assigned',
        'description': 'To Class 8A - Due Tomorrow',
        'time': '2 hours ago',
        'color': const Color(0xFFF59E0B),
      },
      {
        'type': 'attendance',
        'title': 'Attendance Marked',
        'description': 'For Class 7B - 28/30 Present',
        'time': '4 hours ago',
        'color': const Color(0xFF10B981),
      },
      {
        'type': 'marks',
        'title': 'Science Test Marks Entered',
        'description': 'Class 9A - Average: 85%',
        'time': '1 day ago',
        'color': primaryColor,
      },
      {
        'type': 'announcement',
        'title': 'New Announcement Posted',
        'description': 'Parent-Teacher Meeting Schedule',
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
            }).toList(),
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
        return Icons.people_alt_rounded;
      case 'marks':
        return Icons.grading_rounded;
      case 'announcement':
        return Icons.announcement_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }
}
