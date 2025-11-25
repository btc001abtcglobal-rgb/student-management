import 'package:flutter/material.dart';
import 'package:student_management/core/routes/app_routes.dart';

class TeacherChatListScreen extends StatefulWidget {
  const TeacherChatListScreen({super.key});

  @override
  State<TeacherChatListScreen> createState() => _TeacherChatListScreenState();
}

class _TeacherChatListScreenState extends State<TeacherChatListScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;

  // Sample chat data
  final List<Map<String, dynamic>> _chats = [
    {
      'id': '1',
      'name': 'John Parent',
      'student': 'Alex Johnson - Class 7A',
      'lastMessage': 'Hello, could you please share the homework?',
      'time': '10:30 AM',
      'unreadCount': 2,
      'isOnline': true,
      'isPinned': true,
      'messageType': 'text',
      'avatar':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
    },
    {
      'id': '2',
      'name': 'Sarah Wilson',
      'student': 'Mike Wilson - Class 8B',
      'lastMessage': 'Thank you for the feedback on the project',
      'time': 'Yesterday',
      'unreadCount': 0,
      'isOnline': false,
      'isPinned': false,
      'messageType': 'text',
      'avatar':
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
    },
    {
      'id': '3',
      'name': 'Robert Davis',
      'student': 'Emma Davis - Class 7A',
      'lastMessage': 'When is the next parent-teacher meeting?',
      'time': 'Yesterday',
      'unreadCount': 1,
      'isOnline': true,
      'isPinned': true,
      'messageType': 'text',
      'avatar':
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
    },
    {
      'id': '4',
      'name': 'Class 7A Group',
      'student': '28 members',
      'lastMessage': 'Maria: Does anyone have the science notes?',
      'time': '2 days ago',
      'unreadCount': 5,
      'isOnline': false,
      'isPinned': false,
      'isGroup': true,
      'messageType': 'text',
      'avatar':
          'https://images.unsplash.com/photo-1517077304055-6e89abbf09b0?w=150&h=150&fit=crop&crop=face',
    },
    {
      'id': '5',
      'name': 'Lisa Brown',
      'student': 'Tom Brown - Class 8B',
      'lastMessage': 'Tom will be absent tomorrow due to fever',
      'time': '3 days ago',
      'unreadCount': 0,
      'isOnline': false,
      'isPinned': false,
      'messageType': 'text',
      'avatar':
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
    },
    {
      'id': '6',
      'name': 'Mathematics Department',
      'student': '8 teachers',
      'lastMessage': 'Mr. Smith: Meeting at 3 PM today',
      'time': '1 week ago',
      'unreadCount': 0,
      'isOnline': false,
      'isPinned': false,
      'isGroup': true,
      'messageType': 'text',
      'avatar':
          'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150&h=150&fit=crop&crop=face',
    },
  ];

  void _showNewChatOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: primaryColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "New Message",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: Color(0xFF64748B),
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),

            // Options List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Column(
                children: [
                  // Start New Individual Chat
                  _buildOptionTile(
                    icon: Icons.person_add_rounded,
                    title: "Start New Individual Chat",
                    subtitle: "Message a parent or student",
                    iconColor: const Color(0xFF6366F1),
                    onTap: _startNewChat,
                  ),

                  // Create Group Chat
                  _buildOptionTile(
                    icon: Icons.group_add_rounded,
                    title: "Create Group Chat",
                    subtitle: "Create a group with multiple parents",
                    iconColor: const Color(0xFF3B82F6),
                    onTap: _createGroup,
                  ),

                  // Search Contacts
                  _buildOptionTile(
                    icon: Icons.search_rounded,
                    title: "Search Contacts",
                    subtitle: "Find and message contacts",
                    iconColor: const Color(0xFF8B5CF6),
                    onTap: _searchContacts,
                  ),

                  // Invite Parent
                  _buildOptionTile(
                    icon: Icons.person_outline_rounded,
                    title: "Invite Parent",
                    subtitle: "Invite a parent to join the platform",
                    iconColor: const Color(0xFF10B981),
                    onTap: _inviteParent,
                  ),

                  // Scan QR to Start Chat
                  _buildOptionTile(
                    icon: Icons.qr_code_rounded,
                    title: "Scan QR to Start Chat",
                    subtitle: "Scan a QR code to connect",
                    iconColor: const Color(0xFFF59E0B),
                    onTap: _scanQRCode,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          onTap();
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 2),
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
                color: Color(0xFFCBD5E1),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Handler methods
  void _startNewChat() {
    // Implement start new individual chat functionality
    print("Starting new individual chat...");
    // Navigator.pushNamed(context, AppRoutes.newIndividualChat);
  }

  void _createGroup() {
    // Implement create group chat functionality
    print("Creating group chat...");
    // Navigator.pushNamed(context, AppRoutes.createGroup);
  }

  void _searchContacts() {
    // Implement search contacts functionality
    print("Searching contacts...");
    // Navigator.pushNamed(context, AppRoutes.searchContacts);
  }

  void _inviteParent() {
    // Implement invite parent functionality
    print("Inviting parent...");
    // Navigator.pushNamed(context, AppRoutes.inviteParent);
  }

  void _scanQRCode() {
    // Implement scan QR code functionality
    print("Scanning QR code...");
    // Navigator.pushNamed(context, AppRoutes.scanQR);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(isSmall, isMedium),

            // Search Bar
            _buildSearchBar(isSmall, isMedium),

            // Chat List
            Expanded(child: _buildChatList(isSmall, isMedium)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isSmall, bool isMedium) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 20 : 24,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Back Button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: Color(0xFF475569),
                size: 20,
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Messages",
                  style: TextStyle(
                    fontSize: isSmall ? 20 : 22,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                Text(
                  "${_chats.length} conversations",
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),

          // New Message Button - UPDATED with _showNewChatOptions
          GestureDetector(
            onTap: _showNewChatOptions,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.add_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(bool isSmall, bool isMedium) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 20 : 24,
        vertical: 16,
      ),
      child: Container(
        height: isSmall ? 48 : 52,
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
        child: TextField(
          decoration: InputDecoration(
            hintText: "Search messages...",
            hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: Color(0xFF64748B),
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              horizontal: isSmall ? 16 : 20,
              vertical: isSmall ? 12 : 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChatList(bool isSmall, bool isMedium) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: isSmall ? 20 : 24),
      itemCount: _chats.length,
      itemBuilder: (context, index) {
        final chat = _chats[index];
        final isGroup = chat['isGroup'] == true;

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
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
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                // Navigate to individual chat screen
                _navigateToChat(chat);
              },
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Avatar with online indicator
                    Stack(
                      children: [
                        // Avatar
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: isGroup
                                ? primaryColor.withOpacity(0.1)
                                : const Color(0xFFF1F5F9),
                            image: isGroup || chat['avatar'].isEmpty
                                ? null
                                : DecorationImage(
                                    image: NetworkImage(chat['avatar'] ?? ""),
                                    fit: BoxFit.cover,
                                  ),
                          ),
                          child: isGroup || chat['avatar'].isEmpty
                              ? Icon(
                                  isGroup
                                      ? Icons.group_rounded
                                      : Icons.person_rounded,
                                  color: isGroup
                                      ? primaryColor
                                      : const Color(0xFF64748B),
                                  size: 24,
                                )
                              : null,
                        ),

                        // Online indicator (only for individuals, not groups)
                        if (!isGroup && chat['isOnline'] == true)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: const Color(0xFF10B981),
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(
                                  color: surfaceColor,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(width: 12),

                    // Chat Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name and Time
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  chat['name'] ?? '',
                                  style: TextStyle(
                                    fontSize: isSmall ? 15 : 16,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF1E293B),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                chat['time'] as String,
                                style: TextStyle(
                                  fontSize: isSmall ? 11 : 12,
                                  color: const Color(0xFF94A3B8),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 4),

                          // Last Message
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  chat['lastMessage'] ?? '',
                                  style: TextStyle(
                                    fontSize: isSmall ? 13 : 14,
                                    color: const Color(0xFF475569),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),

                              // Unread count badge
                              if ((chat['unreadCount'] as int) > 0)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: primaryColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    chat['unreadCount'].toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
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
            ),
          ),
        );
      },
    );
  }

  void _navigateToChat(Map<String, dynamic> chat) {
    Navigator.pushNamed(context, AppRoutes.teacherChat, arguments: chat);
  }
}
