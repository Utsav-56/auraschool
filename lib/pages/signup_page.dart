import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:animate_do/animate_do.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:auraschool/app_configs/consts.dart';
import 'package:auraschool/app_configs/app_routes.dart';
import 'dart:async';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  bool _isLoading = false;
  bool _otpSent = false;
  int _countdown = 60;
  Timer? _timer;

  // Dummy OTP for testing
  final String _dummyOTP = "123456";

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _sendOTP() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
      _otpSent = true;
      _countdown = 60;
    });

    _startCountdown();

    Get.snackbar(
      'OTP Sent',
      'Verification code sent to ${_phoneController.text}',
      backgroundColor: Colors.green,
      colorText: WHITE_COLOR,
      icon: const FaIcon(FontAwesomeIcons.checkCircle, color: WHITE_COLOR),
    );
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown == 0) {
        timer.cancel();
      } else {
        setState(() {
          _countdown--;
        });
      }
    });
  }

  Future<void> _verifyOTP() async {
    if (_otpController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter the verification code',
        backgroundColor: Colors.red,
        colorText: WHITE_COLOR,
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    // Check dummy OTP
    if (_otpController.text == _dummyOTP) {
      setState(() {
        _isLoading = false;
      });

      Get.snackbar(
        'Success',
        'Account verified successfully! You can now login.',
        backgroundColor: Colors.green,
        colorText: WHITE_COLOR,
        icon: const FaIcon(FontAwesomeIcons.checkCircle, color: WHITE_COLOR),
      );

      // Navigate to login page
      Get.offAllNamed(AppRoutes.LOGIN);
    } else {
      setState(() {
        _isLoading = false;
      });

      Get.snackbar(
        'Verification Failed',
        'Invalid verification code. Please try again.',
        backgroundColor: Colors.red,
        colorText: WHITE_COLOR,
        icon: const FaIcon(FontAwesomeIcons.xmark, color: WHITE_COLOR),
      );
    }
  }

  Future<void> _resendOTP() async {
    setState(() {
      _countdown = 60;
    });
    _startCountdown();

    Get.snackbar(
      'OTP Resent',
      'New verification code sent to ${_phoneController.text}',
      backgroundColor: Colors.blue,
      colorText: WHITE_COLOR,
      icon: const FaIcon(FontAwesomeIcons.paperPlane, color: WHITE_COLOR),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                _buildLogo(),
                const SizedBox(height: 40),
                _buildWelcomeText(),
                const SizedBox(height: 40),
                if (!_otpSent) ...[
                  _buildPhoneForm(),
                  const SizedBox(height: 24),
                  _buildSendOTPButton(),
                ] else ...[
                  _buildOTPForm(),
                  const SizedBox(height: 24),
                  _buildVerifyButton(),
                  const SizedBox(height: 16),
                  _buildResendOTP(),
                ],
                const SizedBox(height: 24),
                _buildLoginLink(),
                const SizedBox(height: 20),
                _buildDemoInfo(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return FadeInDown(
      duration: const Duration(milliseconds: 800),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.green.withOpacity(0.8),
                  Colors.teal.withOpacity(0.9),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const FaIcon(
              FontAwesomeIcons.userPlus,
              size: 60,
              color: WHITE_COLOR,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            SCHOOL_NAME,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          Text(
            APPLICATION_TITLE,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeText() {
    return FadeInLeft(
      duration: const Duration(milliseconds: 900),
      child: Column(
        children: [
          Text(
            _otpSent ? 'Verify Your Phone' : 'Create Account',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _otpSent
                ? 'Enter the verification code sent to ${_phoneController.text}'
                : 'Enter your phone number to get started',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneForm() {
    return FadeInUp(
      duration: const Duration(milliseconds: 1000),
      child: TextFormField(
        controller: _phoneController,
        keyboardType: TextInputType.phone,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(10),
        ],
        decoration: InputDecoration(
          labelText: 'Phone Number',
          hintText: 'Enter your 10-digit phone number',
          prefixIcon: const FaIcon(FontAwesomeIcons.phone, size: 20),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.green, width: 2),
          ),
          filled: true,
          fillColor: WHITE_COLOR,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your phone number';
          }
          if (value.length != 10) {
            return 'Phone number must be 10 digits';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildOTPForm() {
    return FadeInUp(
      duration: const Duration(milliseconds: 1000),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.mobileScreen,
                  color: Colors.blue[700],
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Phone: ${_phoneController.text}',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.blue[700],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _otpSent = false;
                      _otpController.clear();
                      _timer?.cancel();
                    });
                  },
                  child: Text(
                    'Change',
                    style: TextStyle(
                      color: Colors.blue[700],
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _otpController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6),
            ],
            decoration: InputDecoration(
              labelText: 'Verification Code',
              hintText: 'Enter 6-digit OTP',
              prefixIcon: const FaIcon(FontAwesomeIcons.key, size: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.green, width: 2),
              ),
              filled: true,
              fillColor: WHITE_COLOR,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSendOTPButton() {
    return SlideInUp(
      duration: const Duration(milliseconds: 1100),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: _isLoading ? null : _sendOTP,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 3,
          ),
          child: _isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: WHITE_COLOR,
                    strokeWidth: 2,
                  ),
                )
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FaIcon(FontAwesomeIcons.paperPlane, color: WHITE_COLOR),
                    SizedBox(width: 12),
                    Text(
                      'Send OTP',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: WHITE_COLOR,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildVerifyButton() {
    return SlideInUp(
      duration: const Duration(milliseconds: 1200),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: _isLoading ? null : _verifyOTP,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 3,
          ),
          child: _isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: WHITE_COLOR,
                    strokeWidth: 2,
                  ),
                )
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FaIcon(FontAwesomeIcons.checkCircle, color: WHITE_COLOR),
                    SizedBox(width: 12),
                    Text(
                      'Verify & Continue',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: WHITE_COLOR,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildResendOTP() {
    return FadeInUp(
      duration: const Duration(milliseconds: 1300),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Didn't receive the code? ",
            style: TextStyle(color: Colors.grey[600], fontSize: 14),
          ),
          _countdown > 0
              ? Text(
                  'Resend in ${_countdown}s',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                )
              : GestureDetector(
                  onTap: _resendOTP,
                  child: const Text(
                    'Resend OTP',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildLoginLink() {
    return FadeInUp(
      duration: const Duration(milliseconds: 1400),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Already have an account? ",
            style: TextStyle(color: Colors.grey[600], fontSize: 16),
          ),
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.LOGIN),
            child: const Text(
              'Login',
              style: TextStyle(
                color: Colors.green,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDemoInfo() {
    return FadeInUp(
      duration: const Duration(milliseconds: 1500),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.infoCircle,
                  color: Colors.green[700],
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Demo Information',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Use any 10-digit phone number\nOTP: $_dummyOTP',
              style: TextStyle(color: Colors.grey[700], fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
