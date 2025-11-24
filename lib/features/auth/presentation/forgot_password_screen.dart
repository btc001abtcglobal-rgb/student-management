import 'package:flutter/material.dart';
import 'package:student_management/core/routes/app_routes.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  bool _isLoading = false;
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleResetPassword() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulate API call to send OTP
      await Future.delayed(const Duration(seconds: 2));

      setState(() => _isLoading = false);

      // Navigate to OTP screen
      Navigator.pushNamed(
        context,
        AppRoutes.otp,
        arguments: {
          'email': _emailController.text,
          'onBackToEmail': () => Navigator.pop(context),
        },
      );
    }
  }

  void _handleBackToLogin() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 360;
    final isMedium = size.width < 400;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isSmall ? 20 : 24,
            vertical: 16,
          ),
          child: Column(
            children: [
              // Back button and header
              _buildHeader(isSmall, isMedium),

              // Main content
              Expanded(child: _buildResetForm(isSmall, isMedium)),

              // Footer
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isSmall, bool isMedium) {
    return Column(
      children: [
        // Back button
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: _handleBackToLogin,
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
                size: 18,
              ),
            ),
          ),
        ),

        SizedBox(height: isSmall ? 20 : 24),

        // App Logo
        Container(
          width: isSmall ? 70 : 80,
          height: isSmall ? 70 : 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            image: const DecorationImage(
              image: NetworkImage(
                "https://lh3.googleusercontent.com/aida-public/AB6AXuD0sQtHl7y8Nq4ticvIySnedRbNl3S0ALm9hwqz9sWCLwuIYk2X5FpwOjausIof5HEj4An3ZoVN4VUYaBorBUeF2CiUM4Jw37mvGgYofsBYzYcu2LVBHSR2K--hJDeYKDN-GU_btC7YgAH-hYaXIjyQgiyc6wco-bbtw_l1W4PituDoRHkBiyIH8_77C7Ul3dl9dESfAsjo5VQU1JBNjfd54H0nuf1kEODfKiqHw0vxU58-WHTiHDwL0XryOu_EfZGIrwwa5Q-pAIc",
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResetForm(bool isSmall, bool isMedium) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Title and description
          Column(
            children: [
              SizedBox(height: isSmall ? 20 : 24),
              Text(
                "Forgot Password?",
                style: TextStyle(
                  fontSize: isSmall ? 24 : 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                  letterSpacing: -0.5,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isSmall ? 8 : 12),
              Text(
                "Enter your email and we'll send you an OTP to reset your password.",
                style: TextStyle(
                  fontSize: isSmall ? 14 : 15,
                  color: const Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),

          SizedBox(height: isSmall ? 32 : 40),

          // Reset Form
          Form(
            key: _formKey,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(isSmall ? 20 : 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Email Field
                  _buildEmailField(isSmall),

                  SizedBox(height: isSmall ? 24 : 28),

                  // Send OTP Button
                  _buildSendOtpButton(isSmall),

                  SizedBox(height: isSmall ? 16 : 20),

                  // Back to Login
                  _buildBackToLoginButton(isSmall),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailField(bool isSmall) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Email Address",
          style: TextStyle(
            fontSize: isSmall ? 14 : 15,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: isSmall ? 6 : 8),
        Container(
          height: isSmall ? 50 : 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
          ),
          child: Row(
            children: [
              SizedBox(width: isSmall ? 14 : 16),
              const Icon(
                Icons.email_outlined,
                color: Color(0xFF64748B),
                size: 18,
              ),
              SizedBox(width: isSmall ? 10 : 12),
              Expanded(
                child: TextFormField(
                  controller: _emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "schoolstudy@edu.in",
                    hintStyle: TextStyle(
                      color: const Color(0xFF94A3B8),
                      fontSize: isSmall ? 14 : 15,
                    ),
                    border: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                  ),
                  style: TextStyle(
                    fontSize: isSmall ? 14 : 15,
                    color: const Color(0xFF1E293B),
                    fontWeight: FontWeight.w500,
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSendOtpButton(bool isSmall) {
    return SizedBox(
      width: double.infinity,
      height: isSmall ? 50 : 54,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleResetPassword,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF667eea),
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          disabledBackgroundColor: const Color(0xFF667eea).withOpacity(0.6),
        ),
        child: _isLoading
            ? SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Colors.white.withOpacity(0.8),
                  ),
                ),
              )
            : Text(
                "Send OTP",
                style: TextStyle(
                  fontSize: isSmall ? 15 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  Widget _buildBackToLoginButton(bool isSmall) {
    return SizedBox(
      width: double.infinity,
      height: isSmall ? 44 : 48,
      child: TextButton(
        onPressed: _handleBackToLogin,
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFF64748B),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          "Back to Login",
          style: TextStyle(
            fontSize: isSmall ? 14 : 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Text(
            "Powered by EduManage Pro",
            style: TextStyle(
              color: const Color(0xFF64748B),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            "v2.1.0",
            style: TextStyle(
              color: const Color(0xFF94A3B8),
              fontSize: 10,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
