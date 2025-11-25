import 'package:flutter/material.dart';
import 'package:student_management/core/theme/app_colors.dart';

class AISettingsScreen extends StatefulWidget {
  const AISettingsScreen({super.key});

  @override
  State<AISettingsScreen> createState() => _AISettingsScreenState();
}

class _AISettingsScreenState extends State<AISettingsScreen> {
  bool _isAIAssistantEnabled = true;
  bool _autoResponseEnabled = false;
  bool _learningModeEnabled = true;
  bool _privacyModeEnabled = true;
  String _selectedModel = 'gpt-4';
  double _responseTemperature = 0.7;

  final List<String> _aiModels = [
    'gpt-4',
    'gpt-3.5-turbo',
    'claude-3',
    'gemini-pro',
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
                        // AI Assistant Section
                        _buildSectionHeader(
                          icon: Icons.auto_awesome_rounded,
                          title: "AI Assistant",
                          subtitle: "Configure your AI assistant settings",
                        ),
                        _buildToggleSetting(
                          title: "Enable AI Assistant",
                          subtitle: "Turn on/off the AI assistant",
                          value: _isAIAssistantEnabled,
                          onChanged: (value) {
                            setState(() {
                              _isAIAssistantEnabled = value;
                            });
                          },
                        ),
                        _buildToggleSetting(
                          title: "Auto Response",
                          subtitle: "Enable automatic responses",
                          value: _autoResponseEnabled,
                          onChanged: (value) {
                            setState(() {
                              _autoResponseEnabled = value;
                            });
                          },
                        ),
                        _buildToggleSetting(
                          title: "Learning Mode",
                          subtitle: "Allow AI to learn from conversations",
                          value: _learningModeEnabled,
                          onChanged: (value) {
                            setState(() {
                              _learningModeEnabled = value;
                            });
                          },
                        ),

                        const SizedBox(height: 24),

                        // Model Settings Section
                        _buildSectionHeader(
                          icon: Icons.smart_toy_rounded,
                          title: "Model Settings",
                          subtitle: "Configure AI model preferences",
                        ),
                        _buildDropdownSetting(
                          title: "AI Model",
                          subtitle: "Select the AI model to use",
                          value: _selectedModel,
                          items: _aiModels,
                          onChanged: (value) {
                            setState(() {
                              _selectedModel = value!;
                            });
                          },
                        ),
                        _buildSliderSetting(
                          title: "Response Temperature",
                          subtitle:
                              "Control response creativity (0.1 = precise, 1.0 = creative)",
                          value: _responseTemperature,
                          onChanged: (value) {
                            setState(() {
                              _responseTemperature = value;
                            });
                          },
                        ),

                        const SizedBox(height: 24),

                        // Privacy & Security Section
                        _buildSectionHeader(
                          icon: Icons.security_rounded,
                          title: "Privacy & Security",
                          subtitle: "Manage your data and privacy settings",
                        ),
                        _buildToggleSetting(
                          title: "Privacy Mode",
                          subtitle: "Enhanced data protection",
                          value: _privacyModeEnabled,
                          onChanged: (value) {
                            setState(() {
                              _privacyModeEnabled = value;
                            });
                          },
                        ),
                        _buildActionSetting(
                          icon: Icons.delete_outline_rounded,
                          title: "Clear Chat History",
                          subtitle: "Delete all conversation data",
                          color: AppColors.error,
                          onTap: _showClearHistoryDialog,
                        ),
                        _buildActionSetting(
                          icon: Icons.download_rounded,
                          title: "Export Chat Data",
                          subtitle: "Download your conversation history",
                          color: AppColors.primary,
                          onTap: _exportChatData,
                        ),

                        const SizedBox(height: 24),

                        // Advanced Settings Section
                        _buildSectionHeader(
                          icon: Icons.tune_rounded,
                          title: "Advanced Settings",
                          subtitle: "Advanced configuration options",
                        ),
                        _buildActionSetting(
                          icon: Icons.code_rounded,
                          title: "API Configuration",
                          subtitle: "Configure API keys and endpoints",
                          color: AppColors.textPrimary,
                          onTap: _showAPIConfiguration,
                        ),
                        _buildActionSetting(
                          icon: Icons.bug_report_rounded,
                          title: "Debug Mode",
                          subtitle: "Enable debugging features",
                          color: AppColors.warning,
                          onTap: _toggleDebugMode,
                        ),

                        const SizedBox(height: 40),

                        // Save Button
                        _buildSaveButton(isSmall),
                        const SizedBox(height: 20),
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
                  "AI Settings",
                  style: TextStyle(
                    fontSize: isSmall ? 18 : 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  "Configure your AI assistant",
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

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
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
                  style: TextStyle(
                    fontSize: 13,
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

  Widget _buildToggleSetting({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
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
          const SizedBox(width: 12),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownSetting({
    required String title,
    required String subtitle,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              underline: const SizedBox(),
              borderRadius: BorderRadius.circular(12),
              items: items.map((String model) {
                return DropdownMenuItem<String>(
                  value: model,
                  child: Text(
                    model,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textPrimary,
                    ),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderSetting({
    required String title,
    required String subtitle,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                value.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          Slider(
            value: value,
            min: 0.1,
            max: 1.0,
            divisions: 9,
            activeColor: AppColors.primary,
            inactiveColor: Colors.grey.shade300,
            onChanged: onChanged,
          ),
          const SizedBox(height: 4),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Precise",
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              Text(
                "Creative",
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionSetting({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: color,
                        ),
                      ),
                      const SizedBox(height: 4),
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

  Widget _buildSaveButton(bool isSmall) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _saveSettings,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: EdgeInsets.symmetric(
            vertical: isSmall ? 14 : 16,
            horizontal: 24,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
        child: Text(
          "Save Settings",
          style: TextStyle(
            fontSize: isSmall ? 15 : 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _saveSettings() {
    // Save settings logic here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Settings saved successfully!"),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
    Navigator.of(context).pop();
  }

  void _showClearHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Clear Chat History"),
        content: const Text(
          "Are you sure you want to clear all chat history? This action cannot be undone.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              // Clear history logic here
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text("Chat history cleared!"),
                  backgroundColor: AppColors.success,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            child: const Text(
              "Clear",
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _exportChatData() {
    // Export logic here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Exporting chat data..."),
        backgroundColor: AppColors.iconColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showAPIConfiguration() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("API Configuration"),
        content: const Text(
          "API configuration feature will be implemented here.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void _toggleDebugMode() {
    setState(() {
      // Toggle debug mode logic
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Debug mode toggled"),
        backgroundColor: AppColors.warning,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
