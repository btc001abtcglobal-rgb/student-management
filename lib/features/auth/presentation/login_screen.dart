import 'package:flutter/material.dart';
import 'package:student_management/features/auth/presentation/forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isPasswordVisible = false;
  bool _isLoading = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      setState(() => _isLoading = false);
      // Handle successful login
    }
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
              // Header Section - Flexible to take available space
              Expanded(flex: 2, child: _buildHeader(isSmall, isMedium)),

              // Login Form - Fixed height but flexible
              Expanded(flex: 3, child: _buildLoginForm(isSmall, isMedium)),

              // Additional Options - Minimal space
              SizedBox(
                height: isSmall ? 80 : 100,
                child: _buildAdditionalOptions(isSmall),
              ),
              SizedBox(height: 17),
              // Footer - Fixed small space
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isSmall, bool isMedium) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // App Logo
        Container(
          width: isSmall ? 80 : 100,
          height: isSmall ? 80 : 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: const DecorationImage(
              image: NetworkImage(
                "https://lh3.googleusercontent.com/aida-public/AB6AXuD0sQtHl7y8Nq4ticvIySnedRbNl3S0ALm9hwqz9sWCLwuIYk2X5FpwOjausIof5HEj4An3ZoVN4VUYaBorBUeF2CiUM4Jw37mvGgYofsBYzYcu2LVBHSR2K--hJDeYKDN-GU_btC7YgAH-hYaXIjyQgiyc6wco-bbtw_l1W4PituDoRHkBiyIH8_77C7Ul3dl9dESfAsjo5VQU1JBNjfd54H0nuf1kEODfKiqHw0vxU58-WHTiHDwL0XryOu_EfZGIrwwa5Q-pAIc",
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),

        SizedBox(height: isSmall ? 16 : 24),

        // Welcome Text
        Column(
          children: [
            Text(
              "Welcome Back!",
              style: TextStyle(
                fontSize: isSmall ? 24 : 28,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
                letterSpacing: -0.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: isSmall ? 6 : 8),
            Text(
              "Login to continue to your account",
              style: TextStyle(
                fontSize: isSmall ? 14 : 15,
                color: const Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLoginForm(bool isSmall, bool isMedium) {
    return Form(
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Email Field
            _buildEmailField(isSmall),

            SizedBox(height: isSmall ? 16 : 20),

            // Password Field
            _buildPasswordField(isSmall),

            SizedBox(height: isSmall ? 12 : 16),

            // Forgot Password & Remember Me
            _buildFormOptions(isSmall),

            SizedBox(height: isSmall ? 20 : 24),

            // Login Button
            _buildLoginButton(isSmall),
          ],
        ),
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

  Widget _buildPasswordField(bool isSmall) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Password",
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
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Enter your password",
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

  Widget _buildFormOptions(bool isSmall) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Remember Me
        Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Icon(
                Icons.check,
                size: 12,
                color: Colors.transparent,
              ),
            ),
            SizedBox(width: isSmall ? 6 : 8),
            Text(
              "Remember me",
              style: TextStyle(
                fontSize: isSmall ? 13 : 14,
                color: const Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),

        // Forgot Password
        // In your login screen's forgot password gesture detector:
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ForgotPasswordScreen(),
              ),
            );
          },
          child: Text(
            "Forgot Password?",
            style: TextStyle(
              color: const Color(0xFF667eea),
              fontSize: isSmall ? 13 : 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton(bool isSmall) {
    return SizedBox(
      width: double.infinity,
      height: isSmall ? 50 : 54,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleLogin,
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
                "Login to Account",
                style: TextStyle(
                  fontSize: isSmall ? 15 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  Widget _buildAdditionalOptions(bool isSmall) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Divider with "or" text
        Row(
          children: [
            Expanded(
              child: Divider(color: const Color(0xFFE2E8F0), thickness: 1),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isSmall ? 12 : 16),
              child: Text(
                "or continue with",
                style: TextStyle(
                  color: const Color(0xFF64748B),
                  fontSize: isSmall ? 13 : 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Divider(color: const Color(0xFFE2E8F0), thickness: 1),
            ),
          ],
        ),

        SizedBox(height: isSmall ? 16 : 20),

        // Social Login Options
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(Icons.g_mobiledata, "Google", isSmall),
            SizedBox(width: isSmall ? 12 : 16),
            _buildSocialButton(Icons.apple, "Apple", isSmall),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(IconData icon, String label, bool isSmall) {
    return Expanded(
      child: Container(
        height: isSmall ? 44 : 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF1E293B), size: isSmall ? 16 : 18),
            SizedBox(width: isSmall ? 6 : 8),
            Text(
              label,
              style: TextStyle(
                color: const Color(0xFF1E293B),
                fontSize: isSmall ? 13 : 14,
                fontWeight: FontWeight.w500,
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
