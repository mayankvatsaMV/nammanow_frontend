// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:nammawave/controller/authcontroller.dart';
// import 'package:nammawave/screens/onboardingscreen/screens/onboarding_router.dart';
// import 'package:nammawave/screens/landingscreen/widgets/screens/landingscreen.dart';
// import 'package:nammawave/services/profilescreen/profile_local_storage_service.dart';
// import 'package:nammawave/themes/apptheme.dart';

// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final AuthController authController = Get.find<AuthController>();
//     final size = MediaQuery.of(context).size;

//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(gradient: AppColors.bgGradient),
//         child: SafeArea(
//           child: Stack(
//             children: [
//               // Background glow blobs
//               Positioned(
//                 top: -80,
//                 right: -60,
//                 child: _GlowBlob(color: AppColors.glowPurple, size: 280),
//               ),
//               Positioned(
//                 bottom: 100,
//                 left: -80,
//                 child: _GlowBlob(color: AppColors.glowOrange, size: 260),
//               ),

//               // Main content
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 28),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: size.height * 0.10),

//                     // Logo / App name
//                     Center(
//                       child: Column(
//                         children: [
//                           Container(
//                             width: 72,
//                             height: 72,
//                             decoration: BoxDecoration(
//                               gradient: AppColors.primaryGradient,
//                               borderRadius: BorderRadius.circular(20),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.glowOrange,
//                                   blurRadius: 24,
//                                   spreadRadius: 4,
//                                 ),
//                               ],
//                             ),
//                             child: const Icon(
//                               Icons.waves_rounded,
//                               color: Colors.white,
//                               size: 38,
//                             ),
//                           ),
//                           const SizedBox(height: 20),
//                           const Text(
//                             'NammaWave',
//                             style: TextStyle(
//                               color: AppColors.textPrimary,
//                               fontSize: 32,
//                               fontWeight: FontWeight.bold,
//                               letterSpacing: 0.5,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           const Text(
//                             'Your city. Your wave.',
//                             style: TextStyle(
//                               color: AppColors.textMuted,
//                               fontSize: 15,
//                               letterSpacing: 0.3,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     SizedBox(height: size.height * 0.08),

//                     // Welcome text
//                     const Text(
//                       'Welcome back 👋',
//                       style: TextStyle(
//                         color: AppColors.textPrimary,
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     const Text(
//                       'Sign in to discover what\'s happening\naround you right now.',
//                       style: TextStyle(
//                         color: AppColors.textSecondary,
//                         fontSize: 14,
//                         height: 1.6,
//                       ),
//                     ),

//                     SizedBox(height: size.height * 0.06),

//                     // Google Sign In Button
//                     Obx(() => _GoogleSignInButton(
//                           isLoading: authController.isLoading.value,
//                           onTap: () async {

//                             if (authController.currentUser.value != null) {
//                               final storedProfile =
//                                   await ProfileStorageService.getProfile();

//                               if (storedProfile == null) {
//                                 Get.offAll(() => OnboardingRouter());
//                               } else {
//                                 Get.offAll(() => LandingScreen());
//                               }
//                             }
//                           },
//                         )),

//                     const Spacer(),

//                     // Footer
//                     Center(
//                       child: Text(
//                         'By continuing, you agree to our Terms & Privacy Policy',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           color: AppColors.textMuted,
//                           fontSize: 11,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── Google Sign In Button ───────────────────────────────────────────────────

// class _GoogleSignInButton extends StatelessWidget {
//   final bool isLoading;
//   final VoidCallback onTap;

//   const _GoogleSignInButton({required this.isLoading, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: isLoading ? null : onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         width: double.infinity,
//         height: 56,
//         decoration: BoxDecoration(
//           color: AppColors.bgCardLight,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppColors.glassBorder),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.glowPurple,
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: isLoading
//             ? const Center(
//                 child: SizedBox(
//                   width: 22,
//                   height: 22,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2.5,
//                     valueColor:
//                         AlwaysStoppedAnimation<Color>(AppColors.orange),
//                   ),
//                 ),
//               )
//             : Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Google "G" icon using colored text (no asset needed)
//                   const Text(
//                     'G',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.orange,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   const Text(
//                     'Continue with Google',
//                     style: TextStyle(
//                       color: AppColors.textPrimary,
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       letterSpacing: 0.3,
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }
// }

// // ─── Glow Blob ───────────────────────────────────────────────────────────────

// class _GlowBlob extends StatelessWidget {
//   final Color color;
//   final double size;

//   const _GlowBlob({required this.color, required this.size});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         boxShadow: [
//           BoxShadow(color: color, blurRadius: size * 0.8, spreadRadius: size * 0.3),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nammawave/controller/authcontroller.dart';
import 'package:nammawave/screens/landingscreen/widgets/screens/landingscreen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/onboardingscreen.dart';
import 'package:nammawave/services/profilescreen/profile_local_storage_service.dart';
import 'package:nammawave/themes/apptheme.dart';

enum _AuthStep { email, otp, password }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController _auth = Get.find<AuthController>();

  final _emailCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  _AuthStep _step = _AuthStep.email;

  // true = signup flow (OTP was triggered), false = direct login
  bool _isSignupFlow = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _otpCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  // ── Step 1: figure out whether to send OTP (signup) or go straight to password (login) ──
  Future<void> _handleEmailContinue() async {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty) return;

    // We try a "forgot password" style probe: just send OTP for signup.
    // If user exists → show password directly.
    // Simplest heuristic: always show password field first, OTP only for signup.
    // Per your backend: login = email + password, signup = otp → password.
    // So: show password field → attempt login → if fails "user not found", offer signup path.
    setState(() {
      _step = _AuthStep.password;
      _isSignupFlow = false;
    });
  }

  // ── Login attempt ──
  Future<void> _handleLogin() async {
    await _auth.login(_emailCtrl.text.trim(), _passwordCtrl.text.trim());
    if (_auth.isLoggedIn.value) {
      _navigateAfterLogin();
    }
  }

  // ── Switch to signup: send OTP ──
  Future<void> _startSignup() async {
    await _auth.sendOTP(_emailCtrl.text.trim());
    if (_auth.otpSent.value) {
      setState(() {
        _step = _AuthStep.otp;
        _isSignupFlow = true;
        _passwordCtrl.clear();
      });
    }
  }

  // ── Step 2 (signup): verify OTP ──
  Future<void> _handleVerifyOtp() async {
    await _auth.verifyOTP(_emailCtrl.text.trim(), _otpCtrl.text.trim());
    if (_auth.otpVerified.value) {
      setState(() => _step = _AuthStep.password);
    }
  }

  // ── Step 3 (signup): create account ──
  Future<void> _handleSignup() async {
    await _auth.signup(_emailCtrl.text.trim(), _passwordCtrl.text.trim());
    // signup() in controller resets state and navigates to /login (same screen)
    // Reset local state for fresh login
    setState(() {
      _step = _AuthStep.password;
      _isSignupFlow = false;
      _passwordCtrl.clear();
      _otpCtrl.clear();
    });
  }

  Future<void> _navigateAfterLogin() async {
    final storedProfile = await ProfileStorageService.getProfile();
    if (storedProfile == null) {
      Get.offAll(() => OnboardingScreen(onComplete: () => Get.offAll(() => LandingScreen()),));
    } else {
      Get.offAll(() => LandingScreen());
    }
  }

  void _goBackToEmail() {
    setState(() {
      _step = _AuthStep.email;
      _isSignupFlow = false;
      _auth.otpSent.value = false;
      _auth.otpVerified.value = false;
      _otpCtrl.clear();
      _passwordCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.bgGradient),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: -80, right: -60,
                child: _GlowBlob(color: AppColors.glowPurple, size: 280),
              ),
              Positioned(
                bottom: 100, left: -80,
                child: _GlowBlob(color: AppColors.glowOrange, size: 260),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: size.height * 0.08),

                    // ── Logo ──
                    Center(
                      child: Column(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.glowOrange,
                                  blurRadius: 24,
                                  spreadRadius: 4,
                                ),
                              ],
                            ),
                            child: const Icon(Icons.waves_rounded,
                                color: Colors.white, size: 34),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'NammaWave',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Your city. Your wave.',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: size.height * 0.06),

                    // ── Step back button ──
                    if (_step != _AuthStep.email)
                      GestureDetector(
                        onTap: _goBackToEmail,
                        child: Row(
                          children: [
                            Icon(Icons.arrow_back_ios_new_rounded,
                                size: 14, color: AppColors.textMuted),
                            const SizedBox(width: 6),
                            Text(
                              'Back',
                              style: TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),

                    if (_step != _AuthStep.email) const SizedBox(height: 16),

                    // ── Heading ──
                    Text(
                      _headingText,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _subheadingText,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        height: 1.6,
                      ),
                    ),

                    SizedBox(height: size.height * 0.04),

                    // ── Fields ──
                    _AuthField(
                      controller: _emailCtrl,
                      label: 'Email',
                      hint: 'you@example.com',
                      keyboardType: TextInputType.emailAddress,
                      enabled: _step == _AuthStep.email,
                    ),

                    if (_step == _AuthStep.otp) ...[
                      const SizedBox(height: 14),
                      _AuthField(
                        controller: _otpCtrl,
                        label: 'OTP',
                        hint: '6-digit code',
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                      ),
                    ],

                    if (_step == _AuthStep.password) ...[
                      const SizedBox(height: 14),
                      _AuthField(
                        controller: _passwordCtrl,
                        label: _isSignupFlow ? 'Create password' : 'Password',
                        hint: '••••••••',
                        obscureText: _obscurePassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.textMuted,
                            size: 18,
                          ),
                          onPressed: () =>
                              setState(() => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),

                    // ── Primary CTA ──
                    Obx(() => _PrimaryButton(
                          label: _ctaLabel,
                          isLoading: _auth.isLoading.value,
                          onTap: _handlePrimaryAction,
                        )),

                    // ── Secondary action (signup toggle / resend) ──
                    const SizedBox(height: 16),
                    _buildSecondaryAction(),

                    const Spacer(),

                    Center(
                      child: Text(
                        'By continuing, you agree to our Terms & Privacy Policy',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Helpers ──

  String get _headingText {
    if (_step == _AuthStep.email) return 'Welcome 👋';
    if (_step == _AuthStep.otp) return 'Check your inbox';
    if (_isSignupFlow) return 'Set a password';
    return 'Enter password';
  }

  String get _subheadingText {
    if (_step == _AuthStep.email) return 'Enter your email to get started.';
    if (_step == _AuthStep.otp) return 'Enter the OTP we sent to ${_emailCtrl.text.trim()}.';
    if (_isSignupFlow) return 'Choose a secure password for your new account.';
    return 'Sign in to ${_emailCtrl.text.trim()}.';
  }

  String get _ctaLabel {
    if (_step == _AuthStep.email) return 'Continue';
    if (_step == _AuthStep.otp) return 'Verify OTP';
    if (_isSignupFlow) return 'Create account';
    return 'Sign in';
  }

  Future<void> _handlePrimaryAction() async {
    if (_step == _AuthStep.email) return _handleEmailContinue();
    if (_step == _AuthStep.otp) return _handleVerifyOtp();
    if (_isSignupFlow) return _handleSignup();
    return _handleLogin();
  }

  Widget _buildSecondaryAction() {
    if (_step == _AuthStep.email) return const SizedBox.shrink();

    if (_step == _AuthStep.otp) {
      return Center(
        child: GestureDetector(
          onTap: () => _auth.sendOTP(_emailCtrl.text.trim()),
          child: Text(
            'Resend OTP',
            style: TextStyle(
              color: AppColors.orange,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    // Password step — show toggle between login and signup
    if (_isSignupFlow) {
      return Center(
        child: GestureDetector(
          onTap: () => setState(() {
            _isSignupFlow = false;
            _step = _AuthStep.password;
            _passwordCtrl.clear();
          }),
          child: RichText(
            text: TextSpan(
              text: 'Already have an account? ',
              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              children: [
                TextSpan(
                  text: 'Sign in',
                  style: TextStyle(
                      color: AppColors.orange, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      );
    } else {
      return Center(
        child: GestureDetector(
          onTap: _startSignup,
          child: RichText(
            text: TextSpan(
              text: "Don't have an account? ",
              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              children: [
                TextSpan(
                  text: 'Sign up',
                  style: TextStyle(
                      color: AppColors.orange, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
}

// ─── Reusable Input Field ─────────────────────────────────────────────────────

class _AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool enabled;
  final Widget? suffixIcon;
  final int? maxLength;

  const _AuthField({
    required this.controller,
    required this.label,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.enabled = true,
    this.suffixIcon,
    this.maxLength,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          enabled: enabled,
          maxLength: maxLength,
          style: TextStyle(color: AppColors.textPrimary, fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 14),
            filled: true,
            fillColor: AppColors.bgCardLight,
            counterText: '',
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.glassBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.glassBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.orange, width: 1.5),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
                  BorderSide(color: AppColors.glassBorder.withOpacity(0.4)),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }
}

// ─── Primary Button ───────────────────────────────────────────────────────────

class _PrimaryButton extends StatelessWidget {
  final String label;
  final bool isLoading;
  final VoidCallback onTap;

  const _PrimaryButton(
      {required this.label, required this.isLoading, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: AppColors.glowOrange,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
        ),
      ),
    );
  }
}

// ─── Glow Blob ────────────────────────────────────────────────────────────────

class _GlowBlob extends StatelessWidget {
  final Color color;
  final double size;

  const _GlowBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
              color: color,
              blurRadius: size * 0.8,
              spreadRadius: size * 0.3),
        ],
      ),
    );
  }
}