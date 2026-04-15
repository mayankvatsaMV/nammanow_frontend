import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nammawave/controller/onboardingcontroller/onboardingcontroller.dart';


// ─────────────────────────────────────────────────────────────────────────────
// APP COLORS  (copy your existing AppColors here or import from mapscreen.dart)
// ─────────────────────────────────────────────────────────────────────────────

abstract class _C {
  static const bg          = Color(0xFF0A0A1A);
  static const bgCard      = Color(0xFF12122A);
  static const bgCardLight = Color(0xFF1A1A35);
  static const glassBorder = Color(0xFF2E2E50);
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFFB0B0D0);
  static const textMuted   = Color(0xFF6060A0);
  static const orange      = Color(0xFFFFA040);
  static const pink        = Color(0xFFFF6B9D);
  static const blue        = Color(0xFF4A90FF);
  static const indigo      = Color(0xFF7C5CFC);
  static const green       = Color(0xFF4ADE80);
  static const purple      = Color(0xFFB845FF);
  static const yellow      = Color(0xFFFFD60A);

  static const primaryGradient = LinearGradient(
    colors: [Color(0xFFFF8C00), Color(0xFFFF4500)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// ONBOARDING ROUTER  (entry point)
// ─────────────────────────────────────────────────────────────────────────────

class OnboardingScreen extends StatefulWidget {
  /// Called after the final step's "Enter App" tap (after saveProfile completes).
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final OnboardingController _ctrl;
  int _step = 0;

  @override
  void initState() {
    super.initState();
    _ctrl = Get.put(OnboardingController());
  }

  void _next() {
    if (_step < 5) {
      setState(() => _step++);
    }
  }

  void _prev() {
    if (_step > 0) setState(() => _step--);
  }

  Future<void> _finish() async {
    await _ctrl.saveProfile();
    widget.onComplete();
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      _WelcomeStep(onNext: _next),
      _IdentityStep(ctrl: _ctrl, onNext: _next, onBack: _prev),
      _InterestsStep(ctrl: _ctrl, onNext: _next, onBack: _prev),
      _SocialRoleStep(ctrl: _ctrl, onNext: _next, onBack: _prev),
      _VerificationStep(ctrl: _ctrl, onNext: _next, onBack: _prev),
      _LocationNotifStep(ctrl: _ctrl, onBack: _prev, onEnter: _finish),
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: _C.bg,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 380),
          transitionBuilder: (child, anim) => SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
            child: FadeTransition(opacity: anim, child: child),
          ),
          child: KeyedSubtree(
            key: ValueKey(_step),
            child: screens[_step],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

Widget _progressDots({required int total, required int current}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(total, (i) {
      final active = i == current;
      return AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        margin: const EdgeInsets.symmetric(horizontal: 3),
        width: active ? 22 : 6,
        height: 6,
        decoration: BoxDecoration(
          gradient: active ? _C.primaryGradient : null,
          color: active ? null : _C.glassBorder,
          borderRadius: BorderRadius.circular(3),
        ),
      );
    }),
  );
}

Widget _backBtn(VoidCallback onBack) {
  return GestureDetector(
    onTap: onBack,
    child: Container(
      width: 40, height: 40,
      decoration: BoxDecoration(
        color: _C.bgCard,
        shape: BoxShape.circle,
        border: Border.all(color: _C.glassBorder),
      ),
      child: const Icon(Icons.arrow_back_ios_new_rounded,
          color: _C.textSecondary, size: 16),
    ),
  );
}

Widget _primaryBtn({
  required String label,
  required VoidCallback onTap,
  Widget? trailing,
  bool enabled = true,
}) {
  return GestureDetector(
    onTap: enabled ? () { HapticFeedback.mediumImpact(); onTap(); } : null,
    child: AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: enabled ? 1.0 : 0.4,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: _C.primaryGradient,
          borderRadius: BorderRadius.circular(26),
          boxShadow: enabled
              ? [BoxShadow(
                  color: _C.orange.withOpacity(0.45),
                  blurRadius: 24, offset: const Offset(0, 8), spreadRadius: 1)]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label,
                style: const TextStyle(
                    color: Colors.white, fontSize: 15,
                    fontWeight: FontWeight.w800, letterSpacing: 0.2)),
            if (trailing != null) ...[const SizedBox(width: 8), trailing],
          ],
        ),
      ),
    ),
  );
}

Widget _ghostBtn({required String label, required VoidCallback onTap, Widget? leading}) {
  return GestureDetector(
    onTap: () { HapticFeedback.selectionClick(); onTap(); },
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: _C.bgCardLight,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _C.glassBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (leading != null) ...[leading, const SizedBox(width: 10)],
          Text(label,
              style: const TextStyle(
                  color: _C.textPrimary, fontSize: 14,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    ),
  );
}

Widget _fieldLabel(String label) => Text(label,
    style: const TextStyle(
        color: _C.textSecondary, fontSize: 12,
        fontWeight: FontWeight.w700, letterSpacing: 0.5));

Widget _textField({
  required TextEditingController controller,
  required String hint,
  required IconData icon,
  String? prefix,
  ValueChanged<String>? onChanged,
}) {
  return TextField(
    controller: controller,
    onChanged: onChanged,
    style: const TextStyle(
        color: _C.textPrimary, fontSize: 14, fontWeight: FontWeight.w600),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: _C.textMuted, fontSize: 14),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 14, right: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: _C.textMuted, size: 18),
            if (prefix != null) ...[
              const SizedBox(width: 6),
              Text(prefix,
                  style: const TextStyle(
                      color: _C.textMuted, fontSize: 14,
                      fontWeight: FontWeight.w700)),
            ],
          ],
        ),
      ),
      filled: true,
      fillColor: _C.bgCardLight,
      contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _C.glassBorder)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _C.glassBorder)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _C.orange, width: 1.5)),
    ),
  );
}

Widget _logo({double size = 24}) => ShaderMask(
      shaderCallback: (b) => _C.primaryGradient.createShader(b),
      child: Text(
        "NammaNow",
        style: TextStyle(
            color: Colors.white, fontSize: size,
            fontWeight: FontWeight.w900, letterSpacing: -0.8),
      ),
    );

// ─────────────────────────────────────────────────────────────────────────────
// STEP 0 — WELCOME
// ─────────────────────────────────────────────────────────────────────────────

class _WelcomeStep extends StatefulWidget {
  final VoidCallback onNext;
  const _WelcomeStep({required this.onNext});

  @override
  State<_WelcomeStep> createState() => _WelcomeStepState();
}

class _WelcomeStepState extends State<_WelcomeStep>
    with TickerProviderStateMixin {
  late final AnimationController _glowCtrl;
  late final AnimationController _textCtrl;
  late final Animation<double> _glowAnim;
  late final Animation<double> _fadeIn;
  late final Animation<Offset> _slideUp;

  @override
  void initState() {
    super.initState();
    _glowCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 4))
      ..repeat(reverse: true);
    _textCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _glowAnim = CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut);
    _fadeIn = CurvedAnimation(parent: _textCtrl, curve: Curves.easeOut);
    _slideUp = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
        .animate(CurvedAnimation(parent: _textCtrl, curve: Curves.easeOutCubic));
    Future.delayed(const Duration(milliseconds: 200),
        () { if (mounted) _textCtrl.forward(); });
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
        AnimatedBuilder(
          animation: _glowAnim,
          builder: (_, __) => CustomPaint(
            size: size,
            painter: _CityGlowPainter(progress: _glowAnim.value),
          ),
        ),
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
                    _logo(size: 20),
                    const SizedBox(height: 32),
                    const Text(
                      "Your city.\nYour people.\nYour nights.",
                      style: TextStyle(
                        color: _C.textPrimary, fontSize: 40,
                        fontWeight: FontWeight.w900,
                        height: 1.12, letterSpacing: -1.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Discover and host real experiences\nin Bangalore — from startup mixers\nto rooftop house parties.",
                      style: TextStyle(
                          color: _C.textSecondary, fontSize: 15,
                          height: 1.6, fontWeight: FontWeight.w400),
                    ),
                    const Spacer(flex: 3),
                    _primaryBtn(label: "Get Started  🔥", onTap: widget.onNext),
                    const SizedBox(height: 10),
                    Center(
                      child: Text(
                        "By continuing you agree to our Terms & Privacy Policy",
                        style: TextStyle(color: _C.textMuted, fontSize: 10),
                        textAlign: TextAlign.center,
                      ),
                    ),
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
}

class _CityGlowPainter extends CustomPainter {
  final double progress;
  _CityGlowPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = _C.bg);
    _glow(canvas, size, 0.1, 0.78, 0.85, _C.orange, 0.13, 0.06, progress);
    _glow(canvas, size, 0.9, 0.18, 0.75, _C.purple, 0.10, 0.05, 1 - progress);
    _glow(canvas, size, 0.85, 0.55, 0.55, _C.blue, 0.07, 0.04, progress);
    _skyline(canvas, size);
  }

  void _glow(Canvas c, Size s, double x, double y, double r,
      Color col, double ba, double va, double t) {
    final center = Offset(s.width * x, s.height * y);
    final radius = s.width * r;
    c.drawCircle(
      center, radius,
      Paint()
        ..shader = RadialGradient(colors: [
          col.withOpacity(ba + va * t), Colors.transparent
        ]).createShader(Rect.fromCircle(center: center, radius: radius)),
    );
  }

  void _skyline(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _C.bgCard.withOpacity(0.7)
      ..style = PaintingStyle.fill;
    final path = Path();
    final bh = size.height * 0.55;
    final w = size.width;

    path.moveTo(0, size.height);
    path.lineTo(0, bh + 60);
    path.lineTo(w * 0.10, bh + 60);
    path.lineTo(w * 0.10, bh);
    path.lineTo(w * 0.115, bh - 20);
    path.lineTo(w * 0.13, bh);
    path.lineTo(w * 0.18, bh - 40);
    path.lineTo(w * 0.20, bh - 40);
    path.lineTo(w * 0.30, bh - 60);
    path.lineTo(w * 0.31, bh);
    path.lineTo(w * 0.42, bh - 20);
    path.lineTo(w * 0.48, bh - 80);
    path.lineTo(w * 0.49, bh - 20);
    path.lineTo(w * 0.55, bh + 30);
    path.lineTo(w * 0.66, bh - 50);
    path.lineTo(w * 0.68, bh - 10);
    path.lineTo(w * 0.74, bh + 40);
    path.lineTo(w * 0.80, bh - 30);
    path.lineTo(w * 0.86, bh + 30);
    path.lineTo(w, bh + 60);
    path.lineTo(w, size.height);
    path.close();
    canvas.drawPath(path, paint);

    final rng = math.Random(42);
    final lp = Paint()..style = PaintingStyle.fill;
    for (int i = 0; i < 60; i++) {
      final wx = rng.nextDouble() * size.width;
      final wy = bh + 10 + rng.nextDouble() * 70;
      final alpha = (0.15 + rng.nextDouble() * 0.35 + progress * 0.1).clamp(0.0, 0.6);
      lp.color = [_C.orange, _C.yellow, _C.blue, Colors.white][i % 4]
          .withOpacity(alpha);
      canvas.drawRect(Rect.fromLTWH(wx, wy, 2.5, 3.5), lp);
    }
  }

  @override
  bool shouldRepaint(_CityGlowPainter old) => old.progress != progress;
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 1 — IDENTITY
// ─────────────────────────────────────────────────────────────────────────────

class _IdentityStep extends StatefulWidget {
  final OnboardingController ctrl;
  final VoidCallback onNext;
  final VoidCallback onBack;
  const _IdentityStep(
      {required this.ctrl, required this.onNext, required this.onBack});

  @override
  State<_IdentityStep> createState() => _IdentityStepState();
}

class _IdentityStepState extends State<_IdentityStep> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _usernameCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.ctrl.editName.value);
    _usernameCtrl =
        TextEditingController(text: widget.ctrl.editUsername.value);

    // Keep local controllers in sync when controller changes externally
    ever(widget.ctrl.editUsername, (v) {
      if (_usernameCtrl.text != v) _usernameCtrl.text = v;
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _usernameCtrl.dispose();
    super.dispose();
  }

  void _onNameChanged(String v) {
    widget.ctrl.onNameChanged(v);
    // Reflect auto-suggested username back into local controller
    final suggested = widget.ctrl.editUsername.value;
    if (_usernameCtrl.text != suggested) {
      _usernameCtrl.text = suggested;
      _usernameCtrl.selection = TextSelection.collapsed(
          offset: _usernameCtrl.text.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final btmPad = MediaQuery.of(context).padding.bottom;

    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                _backBtn(widget.onBack),
                const Spacer(),
                _progressDots(total: 6, current: 1),
                const Spacer(),
                const SizedBox(width: 40),
              ]),
              const SizedBox(height: 32),
              const Text("Who are you?",
                  style: TextStyle(
                      color: _C.textPrimary, fontSize: 30,
                      fontWeight: FontWeight.w900, letterSpacing: -0.8)),
              const SizedBox(height: 6),
              const Text("Let the city know you're here.",
                  style: TextStyle(color: _C.textSecondary, fontSize: 14)),
              const SizedBox(height: 36),
              // Avatar
              Center(child: GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  widget.ctrl.showPhotoOptions();
                },
                child: Obx(() {
                  final hasPhoto = widget.ctrl.pendingPhoto.value != null;
                  return Stack(children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 110, height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: hasPhoto ? _C.primaryGradient : null,
                        color: hasPhoto ? null : _C.bgCardLight,
                        border: Border.all(
                          color: hasPhoto ? _C.orange : _C.glassBorder,
                          width: 2,
                        ),
                        boxShadow: hasPhoto
                            ? [BoxShadow(
                                color: _C.orange.withOpacity(0.4),
                                blurRadius: 24, spreadRadius: 2)]
                            : [],
                      ),
                      child: hasPhoto
                          ? ClipOval(
                              child: Image.file(widget.ctrl.pendingPhoto.value!,
                                  width: 110, height: 110,
                                  fit: BoxFit.cover))
                          : const Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.add_a_photo_rounded,
                                      color: _C.textMuted, size: 28),
                                  SizedBox(height: 6),
                                  Text("Add Photo",
                                      style: TextStyle(
                                          color: _C.textMuted, fontSize: 10,
                                          fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ),
                    ),
                    if (hasPhoto)
                      Positioned(
                        bottom: 2, right: 2,
                        child: Container(
                          width: 30, height: 30,
                          decoration: BoxDecoration(
                            gradient: _C.primaryGradient,
                            shape: BoxShape.circle,
                            border: Border.all(color: _C.bg, width: 2),
                          ),
                          child: const Icon(Icons.edit_rounded,
                              color: Colors.white, size: 14),
                        ),
                      ),
                    Obx(() {
                      if (!widget.ctrl.isUploadingPhoto.value) {
                        return const SizedBox.shrink();
                      }
                      return Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black.withOpacity(0.55),
                          ),
                          child: const Center(
                            child: SizedBox(
                              width: 24, height: 24,
                              child: CircularProgressIndicator(
                                  color: _C.orange, strokeWidth: 2.5),
                            ),
                          ),
                        ),
                      );
                    }),
                  ]);
                }),
              )),
              const SizedBox(height: 32),
              // Name
              _fieldLabel("Full Name"),
              const SizedBox(height: 8),
              _textField(
                controller: _nameCtrl,
                hint: "e.g. Arjun Sharma",
                icon: Icons.person_rounded,
                onChanged: _onNameChanged,
              ),
              const SizedBox(height: 6),
              const Text("Your name will be visible in events you join.",
                  style: TextStyle(color: _C.textMuted, fontSize: 11)),
              const SizedBox(height: 20),
              // Username
              _fieldLabel("Username"),
              const SizedBox(height: 8),
              _textField(
                controller: _usernameCtrl,
                hint: "e.g. arjun_blr",
                icon: Icons.alternate_email_rounded,
                prefix: "@",
                onChanged: (v) => widget.ctrl.editUsername.value = v,
              ),
              const SizedBox(height: 6),
              Obx(() {
                if (widget.ctrl.isCheckingUsername.value) {
                  return const Row(children: [
                    SizedBox(width: 10, height: 10,
                        child: CircularProgressIndicator(
                            color: _C.textMuted, strokeWidth: 1.5)),
                    SizedBox(width: 8),
                    Text("Checking...",
                        style: TextStyle(color: _C.textMuted, fontSize: 11)),
                  ]);
                }
                final ok = widget.ctrl.isUsernameAvailable.value;
                return Row(children: [
                  Container(width: 6, height: 6,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ok ? _C.green : _C.pink)),
                  const SizedBox(width: 6),
                  Text(
                    ok ? "Username is available" : "Username is taken",
                    style: TextStyle(
                        color: ok ? _C.green : _C.pink,
                        fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ]);
              }),
              const SizedBox(height: 40),
              Obx(() => _primaryBtn(
                label: "Continue",
                onTap: widget.onNext,
                enabled: widget.ctrl.canProceedFromIdentity,
                trailing: const Icon(Icons.arrow_forward_rounded,
                    color: Colors.white, size: 18),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 2 — INTERESTS
// ─────────────────────────────────────────────────────────────────────────────

class _InterestsStep extends StatelessWidget {
  final OnboardingController ctrl;
  final VoidCallback onNext;
  final VoidCallback onBack;
  const _InterestsStep(
      {required this.ctrl, required this.onNext, required this.onBack});

  static const _chips = [
    {"label": "Music",          "emoji": "🎵", "color": _C.orange},
    {"label": "Parties",        "emoji": "🎉", "color": _C.pink},
    {"label": "Tech",           "emoji": "💻", "color": _C.blue},
    {"label": "Startups",       "emoji": "🚀", "color": _C.indigo},
    {"label": "Comedy",         "emoji": "🎭", "color": _C.yellow},
    {"label": "Food",           "emoji": "🍕", "color": _C.orange},
    {"label": "Fitness",        "emoji": "🏃", "color": _C.green},
    {"label": "Art",            "emoji": "🎨", "color": _C.purple},
    {"label": "Gaming",         "emoji": "🎮", "color": _C.indigo},
    {"label": "College Events", "emoji": "📚", "color": _C.blue},
    {"label": "Nightlife",      "emoji": "🌙", "color": _C.pink},
    {"label": "Networking",     "emoji": "🤝", "color": _C.green},
  ];

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final btmPad = MediaQuery.of(context).padding.bottom;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              _backBtn(onBack),
              const Spacer(),
              _progressDots(total: 6, current: 2),
              const Spacer(),
              const SizedBox(width: 40),
            ]),
            const SizedBox(height: 32),
            const Text("What's your\nvibe?",
                style: TextStyle(
                    color: _C.textPrimary, fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8, height: 1.15)),
            const SizedBox(height: 8),
            Obx(() {
              final count = ctrl.editInterests.length;
              final ok = count >= 3;
              return Row(children: [
                Text("$count",
                    style: TextStyle(
                        color: ok ? _C.orange : _C.textMuted,
                        fontSize: 13, fontWeight: FontWeight.w800)),
                const Text("/3 selected minimum",
                    style: TextStyle(color: _C.textMuted, fontSize: 13)),
              ]);
            }),
            const SizedBox(height: 6),
            const Text("This powers your feed, trending events & radar.",
                style: TextStyle(color: _C.textSecondary, fontSize: 13, height: 1.5)),
            const SizedBox(height: 24),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _chips.map((c) {
                final label = c["label"] as String;
                final color = c["color"] as Color;
                return Obx(() {
                  final isOn = ctrl.editInterests.contains(label);
                  return GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      ctrl.toggleInterest(label);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: isOn ? color.withOpacity(0.18) : _C.bgCardLight,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: isOn
                              ? color.withOpacity(0.6)
                              : _C.glassBorder,
                          width: isOn ? 1.5 : 1,
                        ),
                        boxShadow: isOn
                            ? [BoxShadow(
                                color: color.withOpacity(0.25),
                                blurRadius: 12, offset: const Offset(0, 3))]
                            : [],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(c["emoji"] as String,
                              style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 7),
                          Text(label,
                              style: TextStyle(
                                  color: isOn ? color : _C.textSecondary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700)),
                          if (isOn) ...[
                            const SizedBox(width: 6),
                            Icon(Icons.check_circle_rounded,
                                color: color, size: 14),
                          ],
                        ],
                      ),
                    ),
                  );
                });
              }).toList(),
            ),
            const SizedBox(height: 36),
            Obx(() {
              final ok = ctrl.canProceedFromInterests;
              return _primaryBtn(
                label: ok ? "Looks good! Continue →" : "Select at least 3",
                onTap: onNext,
                enabled: ok,
              );
            }),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 3 — SOCIAL ROLE
// ─────────────────────────────────────────────────────────────────────────────

class _SocialRoleStep extends StatefulWidget {
  final OnboardingController ctrl;
  final VoidCallback onNext;
  final VoidCallback onBack;
  const _SocialRoleStep(
      {required this.ctrl, required this.onNext, required this.onBack});

  @override
  State<_SocialRoleStep> createState() => _SocialRoleStepState();
}

class _SocialRoleStepState extends State<_SocialRoleStep> {
  late final TextEditingController _igCtrl;
  late final TextEditingController _liCtrl;

  @override
  void initState() {
    super.initState();
    _igCtrl = TextEditingController(text: widget.ctrl.editInstagram.value);
    _liCtrl = TextEditingController(text: widget.ctrl.editLinkedin.value);
  }

  @override
  void dispose() {
    _igCtrl.dispose();
    _liCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final btmPad = MediaQuery.of(context).padding.bottom;

    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                _backBtn(widget.onBack),
                const Spacer(),
                _progressDots(total: 6, current: 3),
                const Spacer(),
                const SizedBox(width: 40),
              ]),
              const SizedBox(height: 32),
              const Text("How do you\nroll?",
                  style: TextStyle(
                      color: _C.textPrimary, fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8, height: 1.15)),
              const SizedBox(height: 8),
              const Text("Tell us your role in the city's social scene.",
                  style: TextStyle(color: _C.textSecondary, fontSize: 14)),
              const SizedBox(height: 28),
              // Role cards
              Obx(() {
                final role = widget.ctrl.editRole.value;
                return Column(children: [
                  Row(children: [
                    _roleCard("👤", "Attendee", "I explore & attend events",
                        role == "attendee",
                        () => widget.ctrl.setRole("attendee")),
                    const SizedBox(width: 10),
                    _roleCard("🎉", "Host", "I organise & create events",
                        role == "host",
                        () => widget.ctrl.setRole("host")),
                  ]),
                  const SizedBox(height: 10),
                  _bothCard(role),
                ]);
              }),
              const SizedBox(height: 28),
              // Social links
              Row(children: [
                const Text("Social Links",
                    style: TextStyle(color: _C.textSecondary, fontSize: 12,
                        fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                      color: _C.bgCardLight,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: _C.glassBorder)),
                  child: const Text("Optional",
                      style: TextStyle(color: _C.textMuted, fontSize: 9)),
                ),
              ]),
              const SizedBox(height: 8),
              const Text("Link your socials to earn a trust badge.",
                  style: TextStyle(color: _C.textMuted, fontSize: 12)),
              const SizedBox(height: 14),
              _socialField(_igCtrl, "@your_instagram", "📸", "Instagram",
                  (v) => widget.ctrl.editInstagram.value = v),
              const SizedBox(height: 10),
              _socialField(_liCtrl, "linkedin.com/in/yourprofile", "💼",
                  "LinkedIn", (v) => widget.ctrl.editLinkedin.value = v),
              const SizedBox(height: 16),
              // Trust badge note
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _C.blue.withOpacity(0.07),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _C.blue.withOpacity(0.2)),
                ),
                child: const Row(children: [
                  Icon(Icons.verified_rounded, color: _C.blue, size: 18),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Verified via social · Builds trust with hosts & attendees",
                      style: TextStyle(
                          color: _C.blue, fontSize: 11,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 32),
              _primaryBtn(
                label: "Continue",
                onTap: widget.onNext,
                trailing: const Icon(Icons.arrow_forward_rounded,
                    color: Colors.white, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleCard(String emoji, String label, String desc,
      bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: () { HapticFeedback.selectionClick(); onTap(); },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? _C.orange.withOpacity(0.12) : _C.bgCardLight,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? _C.orange.withOpacity(0.5) : _C.glassBorder,
              width: isSelected ? 1.5 : 1,
            ),
            boxShadow: isSelected
                ? [BoxShadow(color: _C.orange.withOpacity(0.2),
                    blurRadius: 14, offset: const Offset(0, 4))]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 8),
              Text(label,
                  style: TextStyle(
                      color: isSelected ? _C.textPrimary : _C.textSecondary,
                      fontSize: 14, fontWeight: FontWeight.w800)),
              const SizedBox(height: 3),
              Text(desc,
                  style: const TextStyle(
                      color: _C.textMuted, fontSize: 10, height: 1.4)),
              if (isSelected) ...[
                const SizedBox(height: 8),
                const Align(alignment: Alignment.centerRight,
                    child: Icon(Icons.check_circle_rounded,
                        color: _C.orange, size: 16)),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _bothCard(String role) {
    final isSelected = role == "both";
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        widget.ctrl.setRole("both");
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? _C.orange.withOpacity(0.12) : _C.bgCardLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? _C.orange.withOpacity(0.5) : _C.glassBorder,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(children: [
          const Text("⚡", style: TextStyle(fontSize: 22)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Text("Both",
                    style: TextStyle(color: _C.textPrimary, fontSize: 14,
                        fontWeight: FontWeight.w800)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                      gradient: _C.primaryGradient,
                      borderRadius: BorderRadius.circular(6)),
                  child: const Text("POPULAR",
                      style: TextStyle(color: Colors.white, fontSize: 8,
                          fontWeight: FontWeight.w800)),
                ),
              ]),
              const Text("I attend events and also host them",
                  style: TextStyle(color: _C.textMuted, fontSize: 11)),
            ]),
          ),
          if (isSelected)
            const Icon(Icons.check_circle_rounded, color: _C.orange, size: 20),
        ]),
      ),
    );
  }

  Widget _socialField(TextEditingController ctrl, String hint, String icon,
      String label, ValueChanged<String> onChange) {
    return TextField(
      controller: ctrl,
      onChanged: onChange,
      style: const TextStyle(color: _C.textPrimary, fontSize: 13,
          fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: _C.textMuted, fontSize: 13),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 14, right: 10),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(icon, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 8),
            Text(label,
                style: const TextStyle(color: _C.textMuted, fontSize: 12,
                    fontWeight: FontWeight.w600)),
            const SizedBox(width: 6),
            Container(width: 1, height: 16, color: _C.glassBorder),
          ]),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true,
        fillColor: _C.bgCardLight,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _C.glassBorder)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _C.glassBorder)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _C.orange, width: 1.5)),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 4 — VERIFICATION
// ─────────────────────────────────────────────────────────────────────────────

class _VerificationStep extends StatefulWidget {
  final OnboardingController ctrl;
  final VoidCallback onNext;
  final VoidCallback onBack;
  const _VerificationStep(
      {required this.ctrl, required this.onNext, required this.onBack});

  @override
  State<_VerificationStep> createState() => _VerificationStepState();
}

class _VerificationStepState extends State<_VerificationStep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shieldCtrl;
  late final Animation<double> _shieldAnim;

  @override
  void initState() {
    super.initState();
    _shieldCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 3))
      ..repeat(reverse: true);
    _shieldAnim =
        CurvedAnimation(parent: _shieldCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _shieldCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final btmPad = MediaQuery.of(context).padding.bottom;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              _backBtn(widget.onBack),
              const Spacer(),
              _progressDots(total: 6, current: 4),
              const Spacer(),
              GestureDetector(
                onTap: widget.onNext,
                child: const Text("Skip",
                    style: TextStyle(color: _C.textMuted, fontSize: 13,
                        fontWeight: FontWeight.w600)),
              ),
            ]),
            const SizedBox(height: 36),
            // Animated shield
            Center(
              child: AnimatedBuilder(
                animation: _shieldAnim,
                builder: (_, __) => Container(
                  width: 100, height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(
                      color: _C.green.withOpacity(0.12 + 0.10 * _shieldAnim.value),
                      blurRadius: 30, spreadRadius: 5,
                    )],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [
                        _C.green.withOpacity(0.18),
                        _C.blue.withOpacity(0.12),
                      ], begin: Alignment.topLeft, end: Alignment.bottomRight),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: _C.green.withOpacity(0.35), width: 2),
                    ),
                    child: const Center(
                        child: Text("🛡️", style: TextStyle(fontSize: 44))),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            const Center(child: Text("Get Verified",
                style: TextStyle(color: _C.textPrimary, fontSize: 28,
                    fontWeight: FontWeight.w900, letterSpacing: -0.5))),
            const SizedBox(height: 8),
            const Center(child: Text(
              "Want to host private events?\nGet verified for better reach & trust.",
              textAlign: TextAlign.center,
              style: TextStyle(color: _C.textSecondary, fontSize: 14, height: 1.5),
            )),
            const SizedBox(height: 32),
            _benefit(Icons.lock_open_rounded, _C.orange,
                "Host Private Events", "Access to invite-only parties & house events"),
            const SizedBox(height: 12),
            _benefit(Icons.verified_rounded, _C.blue,
                "Verified Badge", "Stand out with a trust badge on your profile"),
            const SizedBox(height: 12),
            _benefit(Icons.people_alt_rounded, _C.green,
                "More RSVPs", "Attendees trust verified hosts more"),
            const SizedBox(height: 28),
            // Privacy note
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: _C.bgCardLight, borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _C.glassBorder)),
              child: Row(children: [
                Container(
                  width: 34, height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _C.green.withOpacity(0.1),
                    border: Border.all(color: _C.green.withOpacity(0.3)),
                  ),
                  child: const Icon(Icons.security_rounded,
                      color: _C.green, size: 16),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    "🔒 Your Aadhaar data is encrypted end-to-end and never publicly visible.",
                    style: TextStyle(
                        color: _C.textSecondary, fontSize: 11, height: 1.5),
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 24),
            // Verify CTA
            Obx(() {
              final loading = widget.ctrl.isVerifying.value;
              final verified = widget.ctrl.isAadhaarVerified.value;
              return GestureDetector(
                onTap: loading || verified
                    ? null
                    : () {
                        HapticFeedback.mediumImpact();
                        widget.ctrl
                            .startAadhaarVerification()
                            .then((_) => widget.onNext());
                      },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    gradient: loading || verified
                        ? null
                        : const LinearGradient(
                            colors: [Color(0xFF4ADE80), Color(0xFF059669)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                    color: loading ? _C.bgCardLight : null,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: loading
                        ? []
                        : [BoxShadow(color: _C.green.withOpacity(0.4),
                            blurRadius: 20, offset: const Offset(0, 6))],
                  ),
                  child: Center(
                    child: loading
                        ? const SizedBox(width: 22, height: 22,
                            child: CircularProgressIndicator(
                                color: _C.green, strokeWidth: 2.5))
                        : verified
                            ? const Row(mainAxisSize: MainAxisSize.min, children: [
                                Icon(Icons.check_circle_rounded,
                                    color: _C.green, size: 18),
                                SizedBox(width: 8),
                                Text("Verified ✓",
                                    style: TextStyle(color: _C.green, fontSize: 15,
                                        fontWeight: FontWeight.w800)),
                              ])
                            : const Row(mainAxisSize: MainAxisSize.min, children: [
                                Text("🛡️", style: TextStyle(fontSize: 16)),
                                SizedBox(width: 8),
                                Text("Verify with Aadhaar",
                                    style: TextStyle(color: Colors.white,
                                        fontSize: 15, fontWeight: FontWeight.w800)),
                              ]),
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            _ghostBtn(label: "Skip for now", onTap: widget.onNext),
          ],
        ),
      ),
    );
  }

  Widget _benefit(IconData icon, Color color, String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: _C.bgCardLight, borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _C.glassBorder)),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: _C.textPrimary,
                fontSize: 13, fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(desc, style: const TextStyle(color: _C.textMuted, fontSize: 11)),
          ],
        )),
      ]),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 5 — LOCATION & NOTIFICATIONS
// ─────────────────────────────────────────────────────────────────────────────

class _LocationNotifStep extends StatefulWidget {
  final OnboardingController ctrl;
  final VoidCallback onBack;
  final Future<void> Function() onEnter;
  const _LocationNotifStep(
      {required this.ctrl, required this.onBack, required this.onEnter});

  @override
  State<_LocationNotifStep> createState() => _LocationNotifStepState();
}

class _LocationNotifStepState extends State<_LocationNotifStep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pingCtrl;
  late final Animation<double> _pingAnim;

  @override
  void initState() {
    super.initState();
    _pingCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 2))
      ..repeat();
    _pingAnim = CurvedAnimation(parent: _pingCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _pingCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final btmPad = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(24, topPad + 16, 24, btmPad + 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          _backBtn(widget.onBack),
          const Spacer(),
          _progressDots(total: 6, current: 5),
          const Spacer(),
          const SizedBox(width: 40),
        ]),
        const Spacer(),
        // Animated ping
        Center(
          child: SizedBox(
            width: 130, height: 130,
            child: AnimatedBuilder(
              animation: _pingAnim,
              builder: (_, __) => Stack(
                alignment: Alignment.center,
                children: [
                  Opacity(
                    opacity: (1 - _pingAnim.value).clamp(0.0, 1.0),
                    child: Container(
                      width: 80 + _pingAnim.value * 50,
                      height: 80 + _pingAnim.value * 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: _C.orange.withOpacity(0.4), width: 1.5),
                      ),
                    ),
                  ),
                  Container(
                    width: 90, height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _C.orange.withOpacity(0.1),
                      border: Border.all(
                          color: _C.orange.withOpacity(0.3), width: 2),
                    ),
                    child: const Center(
                        child: Text("📍", style: TextStyle(fontSize: 38))),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Center(child: Text("Enable Location",
            style: TextStyle(color: _C.textPrimary, fontSize: 28,
                fontWeight: FontWeight.w900, letterSpacing: -0.5))),
        const SizedBox(height: 8),
        const Center(child: Text(
          "We use your location to show events\nhappening near you right now.",
          textAlign: TextAlign.center,
          style: TextStyle(
              color: _C.textSecondary, fontSize: 14, height: 1.5),
        )),
        const SizedBox(height: 32),
        // Location card
        Obx(() => _permCard(
          emoji: "📍",
          title: "Location Access",
          desc: "Shows events, distances & nearby hosts",
          isGranted: widget.ctrl.locationGranted.value,
          onAllow: () {
            HapticFeedback.mediumImpact();
            widget.ctrl.grantLocation();
          },
        )),
        const SizedBox(height: 10),
        // Notif card
        Obx(() => _permCard(
          emoji: "🔔",
          title: "Notifications",
          desc: "Get alerts for live events & invite requests",
          isGranted: widget.ctrl.notificationsGranted.value,
          onAllow: () {
            HapticFeedback.mediumImpact();
            widget.ctrl.grantNotifications();
          },
        )),
        const Spacer(),
        // Enter button
        Obx(() {
          final anyGranted = widget.ctrl.locationGranted.value ||
              widget.ctrl.notificationsGranted.value;
          final saving = widget.ctrl.isSaving.value;

          return GestureDetector(
            onTap: saving ? null : () {
              HapticFeedback.mediumImpact();
              widget.onEnter();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                gradient: anyGranted && !saving ? _C.primaryGradient : null,
                color: anyGranted && !saving ? null : _C.bgCardLight,
                borderRadius: BorderRadius.circular(26),
                boxShadow: anyGranted && !saving
                    ? [BoxShadow(color: _C.orange.withOpacity(0.45),
                        blurRadius: 24, offset: const Offset(0, 8))]
                    : [],
                border: Border.all(
                  color: anyGranted ? Colors.transparent : _C.glassBorder,
                ),
              ),
              child: Center(
                child: saving
                    ? const SizedBox(width: 22, height: 22,
                        child: CircularProgressIndicator(
                            color: _C.orange, strokeWidth: 2.5))
                    : Text(
                        anyGranted ? "Enter NammaNow 🚀" : "Allow & Continue",
                        style: TextStyle(
                          color: anyGranted ? Colors.white : _C.textMuted,
                          fontSize: 15, fontWeight: FontWeight.w800,
                        ),
                      ),
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
        const Center(
          child: Text("You can change these any time in Settings.",
              style: TextStyle(color: _C.textMuted, fontSize: 10)),
        ),
      ]),
    );
  }

  Widget _permCard({
    required String emoji,
    required String title,
    required String desc,
    required bool isGranted,
    required VoidCallback onAllow,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isGranted ? _C.green.withOpacity(0.07) : _C.bgCardLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isGranted ? _C.green.withOpacity(0.35) : _C.glassBorder,
          width: isGranted ? 1.5 : 1,
        ),
      ),
      child: Row(children: [
        Text(emoji, style: const TextStyle(fontSize: 26)),
        const SizedBox(width: 12),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: _C.textPrimary,
                fontSize: 13, fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(desc, style: const TextStyle(color: _C.textMuted, fontSize: 11)),
          ],
        )),
        const SizedBox(width: 10),
        if (!isGranted)
          GestureDetector(
            onTap: onAllow,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: _C.primaryGradient,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(
                    color: _C.orange.withOpacity(0.35), blurRadius: 8)],
              ),
              child: const Text("Allow",
                  style: TextStyle(color: Colors.white, fontSize: 12,
                      fontWeight: FontWeight.w700)),
            ),
          )
        else
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
                color: _C.green.withOpacity(0.15), shape: BoxShape.circle),
            child: const Icon(Icons.check_rounded, color: _C.green, size: 16),
          ),
      ]),
    );
  }
}