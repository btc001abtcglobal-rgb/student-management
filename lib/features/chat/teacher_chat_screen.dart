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

  // Helper methods to safely access chat data
  String _getChatName() {
    return widget.chatData['name']?.toString() ?? 'Unknown';
  }

  String _getStudentInfo() {
    return widget.chatData['student']?.toString() ?? 'No information';
  }

  String _getAvatarUrl() {
    return widget.chatData['avatar']?.toString() ?? '';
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

          // Avatar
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
                    image: (avatarUrl.isNotEmpty)
                        ? DecorationImage(
                            image: NetworkImage(avatarUrl),
                            fit: BoxFit.cover,
                            onError: (exception, stackTrace) {
                              // Handle image loading errors
                            },
                          )
                        : null,
                  ),
                  child: avatarUrl.isEmpty
                      ? Icon(
                          isGroup ? Icons.group_rounded : Icons.person_rounded,
                          color: isGroup
                              ? primaryColor
                              : const Color(0xFF64748B),
                          size: 22,
                        )
                      : null,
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

          // Action Buttons
          Row(
            children: [
              // Video Call Button
              IconButton(
                icon: Icon(
                  Icons.videocam_rounded,
                  color: primaryColor,
                  size: isSmall ? 22 : 24,
                ),
                onPressed: _videoCall,
              ),

              // Phone Call Button
              IconButton(
                icon: Icon(
                  Icons.call_rounded,
                  color: primaryColor,
                  size: isSmall ? 20 : 22,
                ),
                onPressed: _makePhoneCall,
              ),

              // More Options
              IconButton(
                icon: Icon(
                  Icons.more_vert_rounded,
                  color: const Color(0xFF64748B),
                  size: isSmall ? 20 : 22,
                ),
                onPressed: _showChatDetails,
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
      padding: const EdgeInsets.symmetric(vertical: 16),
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          if (!isMe) ...[
            // Avatar for received messages
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: NetworkImage(_getAvatarUrl()),
                  fit: BoxFit.cover,
                  onError: (exception, stackTrace) {
                    // Handle image loading errors
                  },
                ),
              ),
              child: _getAvatarUrl().isEmpty
                  ? Icon(
                      _isGroup() ? Icons.group_rounded : Icons.person_rounded,
                      color: _isGroup()
                          ? primaryColor
                          : const Color(0xFF64748B),
                      size: 18,
                    )
                  : null,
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
          IconButton(
            icon: Icon(
              Icons.attach_file_rounded,
              color: const Color(0xFF64748B),
              size: isSmall ? 20 : 22,
            ),
            onPressed: _showAttachmentOptions,
          ),

          // Emoji Button
          IconButton(
            icon: Icon(
              Icons.emoji_emotions_outlined,
              color: const Color(0xFF64748B),
              size: isSmall ? 20 : 22,
            ),
            onPressed: _showEmojiPicker,
          ),

          // Message Input Field
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: TextField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: "Type a message...",
                  hintStyle: TextStyle(
                    color: const Color(0xFF94A3B8),
                    fontSize: isSmall ? 14 : 15,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: isSmall ? 12 : 14,
                  ),
                ),
                maxLines: null,
                textInputAction: TextInputAction.send,
                onSubmitted: (text) => _sendMessage(),
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Send Button
          Container(
            width: isSmall ? 44 : 48,
            height: isSmall ? 44 : 48,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconButton(
              icon: const Icon(Icons.send_rounded, color: Colors.white),
              onPressed: _sendMessage,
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

  void _showChatDetails() {
    // Show chat details
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Showing chat details'),
        duration: Duration(milliseconds: 1000),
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

  void _showEmojiPicker() {
    // Implement emoji picker
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Emoji picker'),
        duration: Duration(milliseconds: 500),
      ),
    );
  }
}
