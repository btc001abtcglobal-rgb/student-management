import 'package:flutter/material.dart';
import 'package:student_management/core/theme/app_colors.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  final List<FAQItem> _faqItems = [
    FAQItem(
      question: "How does the AI assistant work?",
      answer:
          "Our AI assistant uses advanced natural language processing to understand and respond to your queries. It can help with various tasks including answering questions, providing information, and assisting with administrative tasks.",
      isExpanded: false,
    ),
    FAQItem(
      question: "Is my conversation data secure?",
      answer:
          "Yes, we take your privacy seriously. All conversations are encrypted and we follow strict data protection protocols. You can enable Privacy Mode for enhanced security.",
      isExpanded: false,
    ),
    FAQItem(
      question: "Can I upload files to the AI assistant?",
      answer:
          "Yes, you can upload various file types including PDFs, images, and documents. The AI can analyze these files and provide insights or answer questions about their content.",
      isExpanded: false,
    ),
    FAQItem(
      question: "How accurate are the AI responses?",
      answer:
          "Our AI assistant is highly accurate but may occasionally provide incomplete or incorrect information. Always verify critical information from official sources.",
      isExpanded: false,
    ),
    FAQItem(
      question: "What should I do if the AI doesn't understand my question?",
      answer:
          "Try rephrasing your question or providing more context. You can also use the file upload feature to share documents that might help the AI better understand your needs.",
      isExpanded: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(isSmall),
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Quick Help Section
                        _buildQuickHelpSection(),
                        const SizedBox(height: 24),

                        // FAQ Section
                        _buildFAQSection(),
                        const SizedBox(height: 24),

                        // Contact Support Section
                        _buildContactSupportSection(),
                        const SizedBox(height: 40),
                      ]),
                    ),
                  ),
                ],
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
        horizontal: isSmall ? 16 : 20,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: isSmall ? 40 : 44,
            height: isSmall ? 40 : 44,
            decoration: BoxDecoration(
              color: AppColors.iconBackground.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_rounded,
                color: AppColors.iconColor,
                size: isSmall ? 18 : 20,
              ),
              onPressed: () => Navigator.of(context).pop(),
              padding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Help & Support",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  "Get help and support for AI Assistant",
                  style: TextStyle(
                    fontSize: isSmall ? 12 : 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickHelpSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.help_outline_rounded,
          title: "Quick Help",
          subtitle: "Get immediate assistance",
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            _buildQuickHelpCard(
              icon: Icons.live_help_rounded,
              title: "AI Guide",
              subtitle: "Learn how to use AI features",
              color: AppColors.primary,
              onTap: _showAIGuide,
            ),
            _buildQuickHelpCard(
              icon: Icons.troubleshoot_rounded,
              title: "Troubleshoot",
              subtitle: "Common issues & solutions",
              color: AppColors.warning,
              onTap: _showTroubleshooting,
            ),
            _buildQuickHelpCard(
              icon: Icons.video_library_rounded,
              title: "Tutorials",
              subtitle: "Watch video guides",
              color: AppColors.iconBackground,
              onTap: _showTutorials,
            ),
            _buildQuickHelpCard(
              icon: Icons.update_rounded,
              title: "Updates",
              subtitle: "Latest features & news",
              color: AppColors.success,
              onTap: _showUpdates,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickHelpCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: color.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFAQSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.question_answer_rounded,
          title: "Frequently Asked Questions",
          subtitle: "Find answers to common questions",
        ),
        const SizedBox(height: 16),
        ..._faqItems.asMap().entries.map((entry) {
          final index = entry.key;
          final faq = entry.value;
          return _buildFAQItem(faq, index);
        }).toList(),
      ],
    );
  }

  Widget _buildFAQItem(FAQItem faq, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.help_outline_rounded,
              color: AppColors.primary,
              size: 16,
            ),
          ),
          title: Text(
            faq.question,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                faq.answer,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
            ),
          ],
          onExpansionChanged: (expanded) {
            setState(() {
              _faqItems[index] = faq.copyWith(isExpanded: expanded);
            });
          },
        ),
      ),
    );
  }

  Widget _buildContactSupportSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.support_agent_rounded,
          title: "Contact Support",
          subtitle: "Get in touch with our support team",
        ),
        const SizedBox(height: 16),
        _buildContactOption(
          icon: Icons.email_rounded,
          title: "Email Support",
          subtitle: "Send us an email",
          color: AppColors.primary,
          onTap: _contactEmailSupport,
        ),
        _buildContactOption(
          icon: Icons.chat_rounded,
          title: "Live Chat",
          subtitle: "Chat with support agent",
          color: AppColors.success,
          onTap: _startLiveChat,
        ),
        _buildContactOption(
          icon: Icons.phone_rounded,
          title: "Phone Support",
          subtitle: "Call our support line",
          color: AppColors.iconColor,
          onTap: _callSupport,
        ),
        _buildContactOption(
          icon: Icons.bug_report_rounded,
          title: "Report a Bug",
          subtitle: "Report technical issues",
          color: AppColors.warning,
          onTap: _reportBug,
        ),
      ],
    );
  }

  Widget _buildContactOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: AppColors.textSecondary,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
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
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Action methods
  void _showAIGuide() {
    _showFeatureDialog(
      "AI Guide",
      "AI guide feature will be implemented here.",
    );
  }

  void _showTroubleshooting() {
    _showFeatureDialog(
      "Troubleshooting",
      "Troubleshooting guide will be implemented here.",
    );
  }

  void _showTutorials() {
    _showFeatureDialog(
      "Tutorials",
      "Video tutorials will be implemented here.",
    );
  }

  void _showUpdates() {
    _showFeatureDialog("Updates", "Latest updates will be shown here.");
  }

  void _contactEmailSupport() {
    // Implement email support
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Opening email client..."),
        backgroundColor: AppColors.iconBackground,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _startLiveChat() {
    // Implement live chat
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Starting live chat..."),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _callSupport() {
    // Implement phone call
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Opening phone dialer..."),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _reportBug() {
    // Implement bug reporting
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Opening bug report form..."),
        backgroundColor: AppColors.warning,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showFeatureDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}

class FAQItem {
  final String question;
  final String answer;
  final bool isExpanded;

  FAQItem({
    required this.question,
    required this.answer,
    required this.isExpanded,
  });

  FAQItem copyWith({String? question, String? answer, bool? isExpanded}) {
    return FAQItem(
      question: question ?? this.question,
      answer: answer ?? this.answer,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}
