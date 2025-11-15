import 'package:flutter/material.dart';
import 'reset_password_screen.dart';

class OtpScreen extends StatefulWidget {
  final String email;
  final VoidCallback onBackToEmail;

  const OtpScreen({
    super.key,
    required this.email,
    required this.onBackToEmail,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  bool _isLoading = false;
  bool _isSuccess = false;

  // OTP fields
  final List<TextEditingController> _otpControllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _otpFocusNodes = List.generate(
    4,
    (index) => FocusNode(),
  );

  @override
  void initState() {
    super.initState();
    // Add listeners to OTP fields for auto-focus
    for (int i = 0; i < _otpControllers.length; i++) {
      _otpControllers[i].addListener(() {
        if (_otpControllers[i].text.length == 1 &&
            i < _otpControllers.length - 1) {
          FocusScope.of(context).requestFocus(_otpFocusNodes[i + 1]);
        }
        if (_otpControllers[i].text.isEmpty && i > 0) {
          FocusScope.of(context).requestFocus(_otpFocusNodes[i - 1]);
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var focusNode in _otpFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _handleVerifyOtp() async {
    if (_validateOtp()) {
      setState(() => _isLoading = true);

      // Simulate OTP verification
      await Future.delayed(const Duration(seconds: 2));

      setState(() => _isLoading = false);

      // Navigate to Reset Password Screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ResetPasswordScreen(email: widget.email, otp: _enteredOtp),
        ),
      );
    }
  }

  bool _validateOtp() {
    for (var controller in _otpControllers) {
      if (controller.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please enter complete OTP'),
            backgroundColor: Color(0xFFEF4444),
          ),
        );
        return false;
      }
    }
    return true;
  }

  String get _enteredOtp {
    return _otpControllers.map((controller) => controller.text).join();
  }

  void _handleBackToLogin() {
    Navigator.of(context).pop();
  }

  void _handleResendOtp() async {
    setState(() => _isLoading = true);

    // Simulate resend OTP API call
    await Future.delayed(const Duration(seconds: 1));

    setState(() => _isLoading = false);

    // Clear existing OTP
    for (var controller in _otpControllers) {
      controller.clear();
    }
    // Focus on first OTP field
    FocusScope.of(context).requestFocus(_otpFocusNodes[0]);

    // Show success message for resend
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('OTP resent to ${widget.email}'),
        backgroundColor: const Color(0xFF10B981),
      ),
    );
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
              Expanded(child: _buildOtpScreen(isSmall, isMedium)),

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
            onTap: widget.onBackToEmail,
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

  Widget _buildOtpScreen(bool isSmall, bool isMedium) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Title and description
          Column(
            children: [
              SizedBox(height: isSmall ? 20 : 24),
              Text(
                "Enter OTP",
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
                "We've sent a 4-digit OTP to ${widget.email}",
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

          // OTP Form
          Container(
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
                // OTP Fields
                _buildOtpFields(isSmall),

                SizedBox(height: isSmall ? 16 : 20),

                // Resend OTP
                _buildResendOtpSection(isSmall),

                SizedBox(height: isSmall ? 24 : 28),

                // Verify OTP Button
                _buildVerifyOtpButton(isSmall),

                SizedBox(height: isSmall ? 16 : 20),

                // Back to Email
                _buildBackToEmailButton(isSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpFields(bool isSmall) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Enter OTP Code",
          style: TextStyle(
            fontSize: isSmall ? 14 : 15,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: isSmall ? 12 : 16),

        // 4 OTP Boxes
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(4, (index) {
            return SizedBox(
              width: isSmall ? 60 : 64,
              height: isSmall ? 60 : 64,
              child: TextFormField(
                controller: _otpControllers[index],
                focusNode: _otpFocusNodes[index],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isSmall ? 20 : 22,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
                keyboardType: TextInputType.number,
                maxLength: 1,
                decoration: InputDecoration(
                  counterText: "",
                  contentPadding: EdgeInsets.zero,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFFE2E8F0),
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF667eea),
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onChanged: (value) {
                  if (value.length == 1 && index < 3) {
                    FocusScope.of(
                      context,
                    ).requestFocus(_otpFocusNodes[index + 1]);
                  }
                  if (value.isEmpty && index > 0) {
                    FocusScope.of(
                      context,
                    ).requestFocus(_otpFocusNodes[index - 1]);
                  }
                },
                onTap: () {
                  // Select all text when tapped
                  _otpControllers[index].selection = TextSelection(
                    baseOffset: 0,
                    extentOffset: _otpControllers[index].text.length,
                  );
                },
              ),
            );
          }),
        ),

        SizedBox(height: isSmall ? 8 : 12),

        // OTP Hint
        Text(
          "Enter the 4-digit code sent to your email",
          style: TextStyle(
            fontSize: isSmall ? 12 : 13,
            color: const Color(0xFF64748B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildResendOtpSection(bool isSmall) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't receive OTP? ",
          style: TextStyle(
            color: const Color(0xFF64748B),
            fontSize: isSmall ? 13 : 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        GestureDetector(
          onTap: _isLoading ? null : _handleResendOtp,
          child: Text(
            "Resend OTP",
            style: TextStyle(
              color: _isLoading
                  ? const Color(0xFF94A3B8)
                  : const Color(0xFF667eea),
              fontSize: isSmall ? 13 : 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVerifyOtpButton(bool isSmall) {
    return SizedBox(
      width: double.infinity,
      height: isSmall ? 50 : 54,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleVerifyOtp,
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
                "Verify OTP",
                style: TextStyle(
                  fontSize: isSmall ? 15 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  Widget _buildBackToEmailButton(bool isSmall) {
    return SizedBox(
      width: double.infinity,
      height: isSmall ? 44 : 48,
      child: TextButton(
        onPressed: widget.onBackToEmail,
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFF64748B),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          "Back to Email",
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
