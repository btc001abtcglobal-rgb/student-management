import 'package:flutter/material.dart';
import 'package:student_management/features/auth/presentation/login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  final String otp;

  const ResetPasswordScreen({
    super.key,
    required this.email,
    required this.otp,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  bool _isLoading = false;
  bool _isSuccess = false;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleResetPassword() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulate API call to reset password
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
        _isSuccess = true;
      });
    }
  }

  void _handleBackToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _handleBackToOtp() {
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
              Expanded(
                child: _isSuccess
                    ? _buildSuccessState(isSmall, isMedium)
                    : _buildResetForm(isSmall, isMedium),
              ),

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
            onTap: _isSuccess ? _handleBackToLogin : _handleBackToOtp,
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
                "Reset Password",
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
                "Create a new password for your account",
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
                  // New Password Field
                  _buildPasswordField(isSmall),

                  SizedBox(height: isSmall ? 16 : 20),

                  // Confirm Password Field
                  _buildConfirmPasswordField(isSmall),

                  SizedBox(height: isSmall ? 24 : 28),

                  // Reset Password Button
                  _buildResetButton(isSmall),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField(bool isSmall) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "New Password",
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
                Icons.lock_outline_rounded,
                color: Color(0xFF64748B),
                size: 18,
              ),
              SizedBox(width: isSmall ? 10 : 12),
              Expanded(
                child: TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter new password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Enter new password",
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
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: isSmall ? 14 : 16),
                  child: Icon(
                    _isPasswordVisible
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                    color: const Color(0xFF64748B),
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmPasswordField(bool isSmall) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Confirm Password",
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
                Icons.lock_outline_rounded,
                color: Color(0xFF64748B),
                size: 18,
              ),
              SizedBox(width: isSmall ? 10 : 12),
              Expanded(
                child: TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: !_isConfirmPasswordVisible,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Confirm your password",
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
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                  });
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: isSmall ? 14 : 16),
                  child: Icon(
                    _isConfirmPasswordVisible
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                    color: const Color(0xFF64748B),
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResetButton(bool isSmall) {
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
                "Reset Password",
                style: TextStyle(
                  fontSize: isSmall ? 15 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  Widget _buildSuccessState(bool isSmall, bool isMedium) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Success Icon
            Container(
              width: isSmall ? 80 : 100,
              height: isSmall ? 80 : 100,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Color(0xFF10B981),
                size: 40,
              ),
            ),

            SizedBox(height: isSmall ? 24 : 32),

            // Success Title
            Text(
              "Password Reset Successful!",
              style: TextStyle(
                fontSize: isSmall ? 24 : 28,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
                letterSpacing: -0.5,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: isSmall ? 12 : 16),

            // Success Message
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isSmall ? 20 : 40),
              child: Text(
                "Your password has been reset successfully. You can now login with your new password.",
                style: TextStyle(
                  fontSize: isSmall ? 14 : 15,
                  color: const Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: isSmall ? 32 : 40),

            // Back to Login Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isSmall ? 20 : 40),
              child: SizedBox(
                width: double.infinity,
                height: isSmall ? 50 : 54,
                child: ElevatedButton(
                  onPressed: _handleBackToLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF667eea),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    "Back to Login",
                    style: TextStyle(
                      fontSize: isSmall ? 15 : 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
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
