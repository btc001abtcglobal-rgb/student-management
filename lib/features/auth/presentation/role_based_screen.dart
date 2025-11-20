import 'package:flutter/material.dart';
import 'package:student_management/features/auth/presentation/login_screen.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen>
    with TickerProviderStateMixin {
  final Color primaryColor = const Color(0xFF013FC2);
  String? _selectedRole;
  late AnimationController _fadeController;
  late AnimationController _scaleController;

  final List<Map<String, dynamic>> roles = [
    {
      'title': 'Student',
      'subtitle': 'Access courses, assignments, and learning materials',
      'icon': Icons.school_rounded,
      'gradient': [Color(0xFF013FC2), Color(0xFF0152E8)],
      'role': 'student',
    },
    {
      'title': 'Teacher',
      'subtitle': 'Manage classes, attendance, and student progress',
      'icon': Icons.people_alt_rounded,
      'gradient': [Color(0xFF10B981), Color(0xFF059669)],
      'role': 'teacher',
    },
    {
      'title': 'Parent',
      'subtitle': 'Monitor your child\'s progress and activities',
      'icon': Icons.family_restroom_rounded,
      'gradient': [Color(0xFFF59E0B), Color(0xFFD97706)],
      'role': 'parent',
    },
    {
      'title': 'Administrator',
      'subtitle': 'Manage school operations and system settings',
      'icon': Icons.admin_panel_settings_rounded,
      'gradient': [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
      'role': 'admin',
    },
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _handleRoleSelection(String role) {
    setState(() {
      _selectedRole = role;
    });
  }

  void _navigateToLogin() {
    if (_selectedRole == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final padding = _getResponsivePadding(size.width);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeController,
          child: Column(
            children: [
              _buildModernHeader(size, padding),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: padding),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      ...List.generate(roles.length, (index) {
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: index == roles.length - 1 ? 0 : 16,
                          ),
                          child: _buildModernRoleCard(
                            role: roles[index],
                            size: size,
                            index: index,
                          ),
                        );
                      }),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              _buildBottomActionSection(size, padding),
            ],
          ),
        ),
      ),
    );
  }

  double _getResponsivePadding(double width) {
    if (width < 360) return 16;
    if (width < 400) return 20;
    if (width < 600) return 24;
    return 28;
  }

  double _getResponsiveFontSize(
    double width,
    double small,
    double medium,
    double large,
  ) {
    if (width < 360) return small;
    if (width < 400) return medium;
    return large;
  }

  Widget _buildModernHeader(Size size, double padding) {
    return Container(
      padding: EdgeInsets.fromLTRB(padding, padding, padding, 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryColor, primaryColor.withOpacity(0.8)],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ScaleTransition(
                scale: CurvedAnimation(
                  parent: _scaleController,
                  curve: Curves.elasticOut,
                ),
                child: Container(
                  width: size.width < 360 ? 56 : 64,
                  height: size.width < 360 ? 56 : 64,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 2,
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
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuD0sQtHl7y8Nq4ticvIySnedRbNl3S0ALm9hwqz9sWCLwuIYk2X5FpwOjausIof5HEj4An3ZoVN4VUYaBorBUeF2CiUM4Jw37mvGgYofsBYzYcu2LVBHSR2K--hJDeYKDN-GU_btC7YgAH-hYaXIjyQgiyc6wco-bbtw_l1W4PituDoRHkBiyIH8_77C7Ul3dl9dESfAsjo5VQU1JBNjfd54H0nuf1kEODfKiqHw0vxU58-WHTiHDwL0XryOu_EfZGIrwwa5Q-pAIc",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => _showModernHelpDialog(context),
                icon: const Icon(
                  Icons.help_outline_rounded,
                  color: Colors.white,
                ),
                iconSize: size.width < 360 ? 24 : 26,
                tooltip: 'Help',
              ),
            ],
          ),
          SizedBox(height: size.width < 360 ? 24 : 28),
          Column(
            children: [
              Text(
                "Choose Your Role",
                style: TextStyle(
                  fontSize: _getResponsiveFontSize(size.width, 26, 30, 34),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: -0.5,
                  height: 1.1,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: size.width < 360 ? 8 : 12),
              Text(
                "Select your role to continue to login",
                style: TextStyle(
                  fontSize: _getResponsiveFontSize(size.width, 14, 15, 16),
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w400,
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          SizedBox(height: size.width < 360 ? 20 : 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStepIndicator(true, "1", "Select"),
              _buildStepConnector(),
              _buildStepIndicator(false, "2", "Login"),
              _buildStepConnector(),
              _buildStepIndicator(false, "3", "Access"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(bool isActive, String number, String label) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
          ),
          child: Center(
            child: Text(
              number,
              style: TextStyle(
                color: isActive ? primaryColor : Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.white.withOpacity(0.7),
            fontSize: 11,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildStepConnector() {
    return Container(
      width: 40,
      height: 2,
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }

  Widget _buildModernRoleCard({
    required Map<String, dynamic> role,
    required Size size,
    required int index,
  }) {
    final isSelected = _selectedRole == role['role'];
    final gradient = role['gradient'] as List<Color>;

    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 400 + (index * 100)),
      curve: Curves.easeOutBack,
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        // Clamp the value to ensure it stays within 0.0-1.0 range
        final clampedValue = value.clamp(0.0, 1.0);
        final translateValue = 50 * (1 - clampedValue);

        return Transform.translate(
          offset: Offset(0, translateValue),
          child: Opacity(opacity: clampedValue, child: child),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? gradient[0] : const Color(0xFFE5E7EB),
            width: isSelected ? 2.5 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? gradient[0].withOpacity(0.25)
                  : Colors.black.withOpacity(0.04),
              blurRadius: isSelected ? 24 : 8,
              offset: Offset(0, isSelected ? 8 : 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _handleRoleSelection(role['role']),
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: EdgeInsets.all(size.width < 360 ? 16 : 20),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: size.width < 360 ? 56 : 64,
                    height: size.width < 360 ? 56 : 64,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: gradient,
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: gradient[0].withOpacity(0.3),
                          blurRadius: isSelected ? 16 : 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      role['icon'],
                      color: Colors.white,
                      size: size.width < 360 ? 28 : 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          role['title'],
                          style: TextStyle(
                            fontSize: _getResponsiveFontSize(
                              size.width,
                              17,
                              18,
                              20,
                            ),
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF111827),
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          role['subtitle'],
                          style: TextStyle(
                            fontSize: _getResponsiveFontSize(
                              size.width,
                              13,
                              14,
                              15,
                            ),
                            color: const Color(0xFF6B7280),
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: gradient,
                            )
                          : null,
                      color: isSelected ? null : const Color(0xFFF3F4F6),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : const Color(0xFFD1D5DB),
                        width: 2,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 18,
                          )
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomActionSection(Size size, double padding) {
    final isButtonEnabled = _selectedRole != null;

    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: double.infinity,
            height: size.width < 360 ? 54 : 58,
            decoration: BoxDecoration(
              gradient: isButtonEnabled
                  ? LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [primaryColor, primaryColor.withOpacity(0.8)],
                    )
                  : null,
              color: isButtonEnabled ? null : const Color(0xFFE5E7EB),
              borderRadius: BorderRadius.circular(16),
              boxShadow: isButtonEnabled
                  ? [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ]
                  : null,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: isButtonEnabled ? _navigateToLogin : null,
                borderRadius: BorderRadius.circular(16),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isButtonEnabled
                            ? "Continue to Login"
                            : "Select a Role to Continue",
                        style: TextStyle(
                          fontSize: _getResponsiveFontSize(
                            size.width,
                            15,
                            16,
                            17,
                          ),
                          fontWeight: FontWeight.bold,
                          color: isButtonEnabled
                              ? Colors.white
                              : const Color(0xFF9CA3AF),
                          letterSpacing: 0.3,
                        ),
                      ),
                      if (isButtonEnabled) ...[
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Your data is secured and encrypted",
            style: TextStyle(
              fontSize: _getResponsiveFontSize(size.width, 12, 13, 14),
              color: const Color(0xFF9CA3AF),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  void _showModernHelpDialog(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final padding = _getResponsivePadding(size.width);

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss',
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          child: Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: EdgeInsets.all(padding),
            child: Container(
              constraints: BoxConstraints(
                maxHeight: size.height * 0.75,
                maxWidth: 500,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(padding),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primaryColor, primaryColor.withOpacity(0.8)],
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(28),
                        topRight: Radius.circular(28),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.info_outline_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Role Information',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: _getResponsiveFontSize(
                                    size.width,
                                    20,
                                    22,
                                    24,
                                  ),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Choose the right role for you',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: _getResponsiveFontSize(
                                    size.width,
                                    13,
                                    14,
                                    15,
                                  ),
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
                          ),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    child: ListView(
                      shrinkWrap: true,
                      padding: EdgeInsets.all(padding),
                      children: List.generate(roles.length, (index) {
                        final role = roles[index];
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: index == roles.length - 1 ? 0 : 16,
                          ),
                          child: _buildHelpRoleCard(role, size),
                        );
                      }),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(padding),
                    child: SizedBox(
                      width: double.infinity,
                      height: size.width < 360 ? 50 : 54,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          'Got It',
                          style: TextStyle(
                            fontSize: _getResponsiveFontSize(
                              size.width,
                              15,
                              16,
                              17,
                            ),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHelpRoleCard(Map<String, dynamic> role, Size size) {
    final gradient = role['gradient'] as List<Color>;

    return Container(
      padding: EdgeInsets.all(size.width < 360 ? 14 : 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(role['icon'], color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role['title'],
                  style: TextStyle(
                    fontSize: _getResponsiveFontSize(size.width, 16, 17, 18),
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  role['subtitle'],
                  style: TextStyle(
                    fontSize: _getResponsiveFontSize(size.width, 13, 14, 15),
                    color: const Color(0xFF6B7280),
                    height: 1.4,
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
