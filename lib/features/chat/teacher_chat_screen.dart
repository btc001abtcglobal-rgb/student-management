import 'package:flutter/material.dart';

class TeacherChatScreen extends StatefulWidget {
  final Map<String, dynamic> chatData;

  const TeacherChatScreen({super.key, required this.chatData});

  @override
  State<TeacherChatScreen> createState() => _TeacherChatScreenState();
}

class _TeacherChatScreenState extends State<TeacherChatScreen> {
  final Color primaryColor = const Color(0xFF013FC2);
  final Color backgroundColor = const Color(0xFFF8FAFC);
  final Color surfaceColor = Colors.white;
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // Sample messages data
  final List<Map<String, dynamic>> _messages = [
    {
      'id': '1',
      'text': 'Hello, could you please share the homework for this week?',
      'isMe': false,
      'time': '10:25 AM',
      'type': 'text',
      'status': 'delivered',
    },
    {
      'id': '2',
      'text': 'Sure! I\'ll share the homework details right away.',
      'isMe': true,
      'time': '10:26 AM',
      'type': 'text',
      'status': 'read',
    },
    {
      'id': '3',
      'text': 'The homework is about algebraic expressions from chapter 5.',
      'isMe': true,
      'time': '10:26 AM',
      'type': 'text',
      'status': 'read',
    },
    {
      'id': '4',
      'text': 'Thank you! When is the submission date?',
      'isMe': false,
      'time': '10:28 AM',
      'type': 'text',
      'status': 'delivered',
    },
    {
      'id': '5',
      'text':
          'The submission is due next Monday. Students need to complete problems 1-10 from page 78.',
      'isMe': true,
      'time': '10:30 AM',
      'type': 'text',
      'status': 'read',
    },
    {
      'id': '6',
      'text': 'Great, thank you for the information!',
      'isMe': false,
      'time': '10:30 AM',
      'type': 'text',
      'status': 'delivered',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Auto-scroll to bottom when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final newMessage = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'text': text,
      'isMe': true,
      'time': _getCurrentTime(),
      'type': 'text',
      'status': 'sent',
    };

    setState(() {
      _messages.add(newMessage);
    });

    _messageController.clear();
    _scrollToBottom();

    // Simulate reply after 1 second
    Future.delayed(const Duration(seconds: 1), () {
      final replyMessage = {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'text': 'Thank you for your message!',
        'isMe': false,
        'time': _getCurrentTime(),
        'type': 'text',
        'status': 'delivered',
      };

      setState(() {
        _messages.add(replyMessage);
      });
      _scrollToBottom();
    });
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    return '${now.hour}:${now.minute.toString().padLeft(2, '0')}';
  }

  void _showMessageOptions(Map<String, dynamic> message) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.copy_rounded, color: Color(0xFF64748B)),
              title: const Text('Copy Message'),
              onTap: () {
                Navigator.pop(context);
                // Implement copy functionality
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.share_rounded,
                color: Color(0xFF64748B),
              ),
              title: const Text('Share Message'),
              onTap: () {
                Navigator.pop(context);
                // Implement share functionality
              },
            ),
            if (message['isMe'] == true)
              ListTile(
                leading: const Icon(Icons.delete_rounded, color: Colors.red),
                title: const Text(
                  'Delete Message',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _deleteMessage(message);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _deleteMessage(Map<String, dynamic> message) {
    setState(() {
      _messages.removeWhere((msg) => msg['id'] == message['id']);
    });
  }

  void _makePhoneCall() {
    // Implement phone call functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Calling ${_getChatName()}'),
        duration: const Duration(milliseconds: 1000),
      ),
    );
  }

  void _videoCall() {
    // Implement video call functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Starting video call with ${_getChatName()}'),
        duration: const Duration(milliseconds: 1000),
      ),
    );
  }

  void _showCallOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Audio Call Option
            ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(
                  Icons.call_rounded,
                  color: const Color(0xFF10B981),
                  size: 26,
                ),
              ),
              title: const Text(
                'Audio Call',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              subtitle: const Text('Make a voice call'),
              onTap: () {
                Navigator.pop(context);
                _makePhoneCall();
              },
            ),

            // Video Call Option
            ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(
                  Icons.videocam_rounded,
                  color: primaryColor,
                  size: 26,
                ),
              ),
              title: const Text(
                'Video Call',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              subtitle: const Text('Make a video call'),
              onTap: () {
                Navigator.pop(context);
                _videoCall();
              },
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------
  // FIXED: MODERN 3-DOTS BOTTOM SHEET MENU (No overflow)
  // ---------------------------------------
  void _showChatDetails() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true, // FIX: Allow scrolling when content is too long
      builder: (context) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: SafeArea(
          // FIX: Added SafeArea for better handling
          child: SingleChildScrollView(
            // FIX: Added scrolling capability
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with profile info
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.grey.shade200, width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Avatar - FIXED: Better error handling for broken URLs
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: _isGroup()
                              ? primaryColor.withOpacity(0.1)
                              : const Color(0xFFF1F5F9),
                        ),
                        child: _getAvatarUrl().isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.network(
                                  _getAvatarUrl(),
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    // Show placeholder if image fails to load
                                    return Icon(
                                      _isGroup()
                                          ? Icons.group_rounded
                                          : Icons.person_rounded,
                                      color: _isGroup()
                                          ? primaryColor
                                          : const Color(0xFF64748B),
                                      size: 28,
                                    );
                                  },
                                ),
                              )
                            : Icon(
                                _isGroup()
                                    ? Icons.group_rounded
                                    : Icons.person_rounded,
                                color: _isGroup()
                                    ? primaryColor
                                    : const Color(0xFF64748B),
                                size: 28,
                              ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _getChatName(),
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E293B),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _getStudentInfo(),
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Menu Options
                _buildMenuOption(
                  icon: Icons.person_outline_rounded,
                  title: 'View Profile',
                  onTap: () {
                    Navigator.pop(context);
                    _viewProfile();
                  },
                ),
                _buildMenuOption(
                  icon: Icons.search_rounded,
                  title: 'Search Messages',
                  onTap: () {
                    Navigator.pop(context);
                    _searchMessages();
                  },
                ),
                _buildMenuOption(
                  icon: Icons.notifications_off_rounded,
                  title: 'Mute Notifications',
                  onTap: () {
                    Navigator.pop(context);
                    _muteNotifications();
                  },
                ),
                _buildMenuOption(
                  icon: Icons.cleaning_services_rounded,
                  title: 'Clear Chat',
                  onTap: () {
                    Navigator.pop(context);
                    _clearChat();
                  },
                ),
                _buildMenuOption(
                  icon: Icons.delete_outline_rounded,
                  title: 'Delete Chat',
                  color: Colors.red,
                  onTap: () {
                    Navigator.pop(context);
                    _deleteChat();
                  },
                ),
                _buildMenuOption(
                  icon: Icons.flag_outlined,
                  title: 'Report',
                  color: Colors.red,
                  onTap: () {
                    Navigator.pop(context);
                    _reportChat();
                  },
                ),

                // Close button
                Container(
                  margin: const EdgeInsets.all(16),
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF1F5F9),
                      foregroundColor: const Color(0xFF64748B),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuOption({
    required IconData icon,
    required String title,
    Color? color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: (color ?? const Color(0xFF013FC2)).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color ?? const Color(0xFF013FC2), size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? const Color(0xFF1E293B),
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        color: Colors.grey.shade400,
        size: 16,
      ),
      onTap: onTap,
    );
  }

  // Menu option handlers
  void _viewProfile() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Viewing ${_getChatName()}\'s profile'),
        duration: const Duration(milliseconds: 1000),
      ),
    );
  }

  void _searchMessages() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening message search'),
        duration: const Duration(milliseconds: 1000),
      ),
    );
  }

  void _muteNotifications() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Muting notifications for ${_getChatName()}'),
        duration: const Duration(milliseconds: 1000),
      ),
    );
  }

  void _clearChat() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Chat'),
        content: const Text(
          'Are you sure you want to clear all messages? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Chat cleared successfully')),
              );
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _deleteChat() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Chat'),
        content: const Text(
          'Are you sure you want to delete this chat? All messages will be permanently removed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Chat deleted successfully')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _reportChat() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report Chat'),
        content: const Text('Please select a reason for reporting this chat.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Chat reported successfully')),
              );
            },
            child: const Text('Report', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------
  // MODERN MESSAGE INPUT BAR
  // ---------------------------------------
  Widget _buildMessageInputBar(bool isSmall, bool isMedium) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 16 : 20,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Attachment Button
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(
                Icons.attach_file_rounded,
                color: const Color(0xFF475569),
                size: 20,
              ),
              onPressed: _showAttachmentOptions,
            ),
          ),

          const SizedBox(width: 8),

          // Message Input Field
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: "Type a message...",
                        hintStyle: TextStyle(
                          color: const Color(0xFF94A3B8),
                          fontSize: isSmall ? 14 : 16,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: isSmall ? 12 : 14,
                        ),
                      ),
                      maxLines: null,
                      textInputAction: TextInputAction.send,
                      onChanged: (text) {
                        setState(() {}); // Rebuild to update send button state
                      },
                      onSubmitted: (text) => _sendMessage(),
                    ),
                  ),

                  // Send Button inside text field
                  IconButton(
                    icon: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: _messageController.text.trim().isEmpty
                            ? const Color(0xFFCBD5E1)
                            : primaryColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    onPressed: _messageController.text.trim().isEmpty
                        ? null
                        : _sendMessage,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods to safely access chat data
  String _getChatName() {
    return widget.chatData['name']?.toString() ?? 'Unknown';
  }

  String _getStudentInfo() {
    return widget.chatData['student']?.toString() ?? 'No information';
  }

  String _getAvatarUrl() {
    // Use a placeholder image or empty string to avoid 404 errors
    final url = widget.chatData['avatar']?.toString() ?? '';
    // If the URL is known to be invalid, return empty string
    if (url.contains('unsplash.com/photo-1494790108755-2616b612b786')) {
      return '';
    }
    return url;
  }

  bool _isGroup() {
    return widget.chatData['isGroup'] == true;
  }

  bool _isOnline() {
    return widget.chatData['isOnline'] == true;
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
            // Custom Header
            _buildChatHeader(isSmall, isMedium),

            // Messages List
            Expanded(child: _buildMessagesList(isSmall, isMedium)),

            // Message Input Bar
            _buildMessageInputBar(isSmall, isMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildChatHeader(bool isSmall, bool isMedium) {
    final isGroup = _isGroup();
    final avatarUrl = _getAvatarUrl();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 16 : 20,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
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

          const SizedBox(width: 12),

          // Avatar - FIXED: Better error handling for network images
          GestureDetector(
            onTap: _showProfile,
            child: Stack(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: isGroup
                        ? primaryColor.withOpacity(0.1)
                        : const Color(0xFFF1F5F9),
                  ),
                  child: avatarUrl.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.network(
                            avatarUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              // Show placeholder icon if image fails to load
                              return Icon(
                                isGroup
                                    ? Icons.group_rounded
                                    : Icons.person_rounded,
                                color: isGroup
                                    ? primaryColor
                                    : const Color(0xFF64748B),
                                size: 22,
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Icon(
                                isGroup
                                    ? Icons.group_rounded
                                    : Icons.person_rounded,
                                color: isGroup
                                    ? primaryColor
                                    : const Color(0xFF64748B),
                                size: 22,
                              );
                            },
                          ),
                        )
                      : Icon(
                          isGroup ? Icons.group_rounded : Icons.person_rounded,
                          color: isGroup
                              ? primaryColor
                              : const Color(0xFF64748B),
                          size: 22,
                        ),
                ),

                // Online indicator
                if (!isGroup && _isOnline())
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: surfaceColor, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getChatName(),
                  style: TextStyle(
                    fontSize: isSmall ? 16 : 17,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _getStudentInfo(),
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: const Color(0xFF64748B),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Action Buttons - Only one call button now
          Row(
            children: [
              // Single Call Button that shows options
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: Icon(Icons.call_rounded, color: primaryColor, size: 20),
                  onPressed: _showCallOptions,
                ),
              ),

              const SizedBox(width: 8),

              // More Options
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.more_vert_rounded,
                    color: const Color(0xFF64748B),
                    size: 20,
                  ),
                  onPressed: _showChatDetails,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMessagesList(bool isSmall, bool isMedium) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        return _buildMessageBubble(message, isSmall, isMedium);
      },
    );
  }

  Widget _buildMessageBubble(
    Map<String, dynamic> message,
    bool isSmall,
    bool isMedium,
  ) {
    final isMe = message['isMe'] == true;
    final messageText = message['text']?.toString() ?? '';
    final messageTime = message['time']?.toString() ?? '';
    final messageStatus = message['status']?.toString() ?? '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          if (!isMe) ...[
            // Avatar for received messages - FIXED: Better error handling
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: _isGroup()
                    ? primaryColor.withOpacity(0.1)
                    : const Color(0xFFF1F5F9),
              ),
              child: _getAvatarUrl().isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        _getAvatarUrl(),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            _isGroup()
                                ? Icons.group_rounded
                                : Icons.person_rounded,
                            color: _isGroup()
                                ? primaryColor
                                : const Color(0xFF64748B),
                            size: 18,
                          );
                        },
                      ),
                    )
                  : Icon(
                      _isGroup() ? Icons.group_rounded : Icons.person_rounded,
                      color: _isGroup()
                          ? primaryColor
                          : const Color(0xFF64748B),
                      size: 18,
                    ),
            ),
          ],

          Flexible(
            child: GestureDetector(
              onLongPress: () => _showMessageOptions(message),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isSmall ? 14 : 16,
                  vertical: isSmall ? 10 : 12,
                ),
                decoration: BoxDecoration(
                  color: isMe ? primaryColor : surfaceColor,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(18),
                    topRight: const Radius.circular(18),
                    bottomLeft: Radius.circular(isMe ? 18 : 4),
                    bottomRight: Radius.circular(isMe ? 4 : 18),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      messageText,
                      style: TextStyle(
                        fontSize: isSmall ? 14 : 15,
                        color: isMe ? Colors.white : const Color(0xFF1E293B),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          messageTime,
                          style: TextStyle(
                            fontSize: isSmall ? 10 : 11,
                            color: isMe
                                ? Colors.white70
                                : const Color(0xFF94A3B8),
                          ),
                        ),
                        if (isMe) ...[
                          const SizedBox(width: 4),
                          Icon(
                            messageStatus == 'read'
                                ? Icons.done_all_rounded
                                : Icons.done_rounded,
                            size: 12,
                            color: messageStatus == 'read'
                                ? Colors.blue.shade200
                                : Colors.white70,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showProfile() {
    // Show user profile
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Showing ${_getChatName()}\'s profile'),
        duration: const Duration(milliseconds: 1000),
      ),
    );
  }

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.photo_rounded, color: primaryColor),
              ),
              title: const Text('Photo & Video Library'),
              onTap: () {
                Navigator.pop(context);
                // Implement photo/video picker
              },
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.camera_alt_rounded,
                  color: Color(0xFF10B981),
                ),
              ),
              title: const Text('Take Photo'),
              onTap: () {
                Navigator.pop(context);
                // Implement camera
              },
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.description_rounded,
                  color: Color(0xFFF59E0B),
                ),
              ),
              title: const Text('Document'),
              onTap: () {
                Navigator.pop(context);
                // Implement document picker
              },
            ),
          ],
        ),
      ),
    );
  }
}
