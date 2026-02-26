import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:nammawave/screens/mapscreen/mapscreen.dart';
import 'package:nammawave/screens/onboardingscreen/screens/onboarding_widgets.dart';
import 'package:nammawave/services/authscreen/authservice.dart';

class WelcomeScreen extends StatefulWidget {
  final VoidCallback onNext;
  const WelcomeScreen({super.key, required this.onNext});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _glowCtrl;
  late AnimationController _textCtrl;
  late Animation<double> _glowAnim;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideUp;

  @override
  void initState() {
    super.initState();
    _glowCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 4))
      ..repeat(reverse: true);
    _textCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));

    _glowAnim = CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut);
    _fadeIn   = CurvedAnimation(parent: _textCtrl, curve: Curves.easeOut);
    _slideUp  = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
        .animate(CurvedAnimation(parent: _textCtrl, curve: Curves.easeOutCubic));

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _textCtrl.forward();
    });
  }

  @override
  void dispose() {
    _glowCtrl.dispose();
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      fit: StackFit.expand,
      children: [
        _buildAnimatedBackground(size),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: FadeTransition(
              opacity: _fadeIn,
              child: SlideTransition(
                position: _slideUp,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(flex: 2),
                    buildLogo(size: 20),
                    const SizedBox(height: 32),
                    _buildHeadline(),
                    const SizedBox(height: 16),
                    _buildSubtext(),
                    const Spacer(flex: 3),
                    buildPrimaryButton(
                      label: "Get Started  🔥",
                      onTap: widget.onNext,
                    ),
                    const SizedBox(height: 12),
                    buildGhostButton(
                      label: "Continue with Google",
                      onTap: () async => await AuthService().signInWithGoogle(),
                      leading: buildGoogleIcon(),
                    ),
                    const SizedBox(height: 10),
                    buildGhostButton(
                      label: "Continue with Phone",
                      onTap: widget.onNext,
                      leading: const Icon(Icons.phone_android_rounded,
                          color: AppColors.green, size: 18),
                    ),
                    const SizedBox(height: 20),
                    _buildTermsText(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Section builders (widget functions) ───────────────────────────────────

  Widget _buildAnimatedBackground(Size size) {
    return AnimatedBuilder(
      animation: _glowAnim,
      builder: (_, __) => CustomPaint(
        size: size,
        painter: _CityGlowPainter(progress: _glowAnim.value),
      ),
    );
  }

  Widget _buildHeadline() {
    return const Text(
      "Your city.\nYour people.\nYour nights.",
      style: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 40,
        fontWeight: FontWeight.w900,
        height: 1.12,
        letterSpacing: -1.2,
      ),
    );
  }

  Widget _buildSubtext() {
    return const Text(
      "Discover and host real experiences\nin Bangalore — from startup mixers\nto rooftop house parties.",
      style: TextStyle(
        color: AppColors.textSecondary,
        fontSize: 15,
        height: 1.6,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _buildTermsText() {
    return Center(
      child: Text(
        "By continuing you agree to our Terms & Privacy Policy",
        style: TextStyle(color: AppColors.textMuted, fontSize: 10),
        textAlign: TextAlign.center,
      ),
    );
  }
}

// ── City glow painter ─────────────────────────────────────────────────────────

class _CityGlowPainter extends CustomPainter {
  final double progress;
  _CityGlowPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = AppColors.bg,
    );

    _drawGlow(canvas, size,
        x: 0.1, y: 0.78, radius: 0.85,
        color: AppColors.orange, baseAlpha: 0.13, varAlpha: 0.06, t: progress);
    _drawGlow(canvas, size,
        x: 0.9, y: 0.18, radius: 0.75,
        color: AppColors.purple, baseAlpha: 0.10, varAlpha: 0.05, t: 1 - progress);
    _drawGlow(canvas, size,
        x: 0.85, y: 0.55, radius: 0.55,
        color: AppColors.blue, baseAlpha: 0.07, varAlpha: 0.04, t: progress);

    _drawCitySkyline(canvas, size);
  }

  void _drawGlow(Canvas canvas, Size size, {
    required double x, required double y, required double radius,
    required Color color, required double baseAlpha, required double varAlpha,
    required double t,
  }) {
    final center = Offset(size.width * x, size.height * y);
    final r = size.width * radius;
    canvas.drawCircle(
      center, r,
      Paint()
        ..shader = RadialGradient(colors: [
          color.withOpacity(baseAlpha + varAlpha * t),
          Colors.transparent,
        ]).createShader(Rect.fromCircle(center: center, radius: r)),
    );
  }

  void _drawCitySkyline(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.bgCard.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    final path = Path();
    final bh = size.height * 0.55;
    final w  = size.width;

    path.moveTo(0, size.height);
    path.lineTo(0, bh + 60);
    path.lineTo(w * 0.04, bh + 60);
    path.lineTo(w * 0.04, bh + 20);
    path.lineTo(w * 0.07, bh + 20);
    path.lineTo(w * 0.07, bh + 60);
    path.lineTo(w * 0.10, bh + 60);
    path.lineTo(w * 0.10, bh);
    path.lineTo(w * 0.115, bh - 20);
    path.lineTo(w * 0.13, bh);
    path.lineTo(w * 0.13, bh + 40);
    path.lineTo(w * 0.18, bh + 40);
    path.lineTo(w * 0.18, bh - 40);
    path.lineTo(w * 0.19, bh - 55);
    path.lineTo(w * 0.20, bh - 40);
    path.lineTo(w * 0.20, bh + 40);
    path.lineTo(w * 0.24, bh + 40);
    path.lineTo(w * 0.24, bh + 10);
    path.lineTo(w * 0.30, bh + 10);
    path.lineTo(w * 0.30, bh - 60);
    path.lineTo(w * 0.305, bh - 75);
    path.lineTo(w * 0.31, bh - 60);
    path.lineTo(w * 0.31, bh + 10);
    path.lineTo(w * 0.36, bh + 10);
    path.lineTo(w * 0.36, bh + 50);
    path.lineTo(w * 0.42, bh + 50);
    path.lineTo(w * 0.42, bh - 20);
    path.lineTo(w * 0.48, bh - 20);
    path.lineTo(w * 0.48, bh - 80);
    path.lineTo(w * 0.485, bh - 92);
    path.lineTo(w * 0.49, bh - 80);
    path.lineTo(w * 0.49, bh - 20);
    path.lineTo(w * 0.55, bh - 20);
    path.lineTo(w * 0.55, bh + 30);
    path.lineTo(w * 0.60, bh + 30);
    path.lineTo(w * 0.60, bh - 10);
    path.lineTo(w * 0.66, bh - 10);
    path.lineTo(w * 0.66, bh - 50);
    path.lineTo(w * 0.67, bh - 60);
    path.lineTo(w * 0.68, bh - 50);
    path.lineTo(w * 0.68, bh - 10);
    path.lineTo(w * 0.74, bh - 10);
    path.lineTo(w * 0.74, bh + 40);
    path.lineTo(w * 0.80, bh + 40);
    path.lineTo(w * 0.80, bh - 30);
    path.lineTo(w * 0.86, bh - 30);
    path.lineTo(w * 0.86, bh + 30);
    path.lineTo(w * 0.92, bh + 30);
    path.lineTo(w * 0.92, bh + 60);
    path.lineTo(w, bh + 60);
    path.lineTo(w, size.height);
    path.close();

    canvas.drawPath(path, paint);
    _drawWindowLights(canvas, size, bh);
  }

  void _drawWindowLights(Canvas canvas, Size size, double bh) {
    final rng = math.Random(42);
    final lightPaint = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < 60; i++) {
      final wx = rng.nextDouble() * size.width;
      final wy = bh + 10 + rng.nextDouble() * 70;
      final alpha = (0.15 + rng.nextDouble() * 0.35 + progress * 0.1).clamp(0.0, 0.6);
      lightPaint.color = [
        AppColors.orange,
        AppColors.yellow,
        AppColors.blue,
        Colors.white,
      ][i % 4].withOpacity(alpha);
      canvas.drawRect(Rect.fromLTWH(wx, wy, 2.5, 3.5), lightPaint);
    }
  }

  @override
  bool shouldRepaint(_CityGlowPainter old) => old.progress != progress;
}
