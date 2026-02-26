import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nammawave/screens/mapscreen/mapscreen.dart';

// ── Progress dots ─────────────────────────────────────────────────────────────
Widget buildProgressDots({required int total, required int current}) {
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
          gradient: active ? AppColors.primaryGradient : null,
          color: active ? null : AppColors.glassBorder,
          borderRadius: BorderRadius.circular(3),
        ),
      );
    }),
  );
}

// ── Back button ───────────────────────────────────────────────────────────────
Widget buildBackBtn({required VoidCallback onBack}) {
  return GestureDetector(
    onTap: onBack,
    child: Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: const Icon(Icons.arrow_back_ios_new_rounded,
          color: AppColors.textSecondary, size: 16),
    ),
  );
}

// ── Primary orange CTA button ─────────────────────────────────────────────────
Widget buildPrimaryButton({
  required String label,
  required VoidCallback onTap,
  Widget? trailing,
}) {
  return GestureDetector(
    onTap: () {
      HapticFeedback.mediumImpact();
      onTap();
    },
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: AppColors.orange.withOpacity(0.45),
            blurRadius: 24,
            offset: const Offset(0, 8),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 8),
            trailing,
          ],
        ],
      ),
    ),
  );
}

// ── Ghost / outline button ────────────────────────────────────────────────────
Widget buildGhostButton({
  required String label,
  required VoidCallback onTap,
  Widget? leading,
}) {
  return GestureDetector(
    onTap: () {
      HapticFeedback.selectionClick();
      onTap();
    },
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (leading != null) ...[
            leading,
            const SizedBox(width: 10),
          ],
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    ),
  );
}

// ── NammaNow logo wordmark ────────────────────────────────────────────────────
Widget buildLogo({double size = 24}) {
  return ShaderMask(
    shaderCallback: (b) => AppColors.primaryGradient.createShader(b),
    child: Text(
      "NammaNow",
      style: TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.8,
      ),
    ),
  );
}

// ── Input field label ─────────────────────────────────────────────────────────
Widget buildFieldLabel(String label) {
  return Text(
    label,
    style: const TextStyle(
      color: AppColors.textSecondary,
      fontSize: 12,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.5,
    ),
  );
}

// ── Standard text field ───────────────────────────────────────────────────────
Widget buildTextField({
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
        color: AppColors.textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w600),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 14, right: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.textMuted, size: 18),
            if (prefix != null) ...[
              const SizedBox(width: 6),
              Text(
                prefix,
                style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 14,
                    fontWeight: FontWeight.w700),
              ),
            ],
          ],
        ),
      ),
      filled: true,
      fillColor: AppColors.bgCardLight,
      contentPadding:
          const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.glassBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.glassBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.orange, width: 1.5),
      ),
    ),
  );
}

// ── Google 'G' icon ───────────────────────────────────────────────────────────
Widget buildGoogleIcon() {
  return SizedBox(
    width: 18,
    height: 18,
    child: CustomPaint(painter: _GooglePainter()),
  );
}

class _GooglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r),
      -3.14159 / 6,
      3.14159 * 4 / 3,
      false,
      Paint()
        ..color = const Color(0xFF4285F4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
    canvas.drawLine(
      Offset(c.dx, c.dy),
      Offset(c.dx + r, c.dy),
      Paint()
        ..color = const Color(0xFF4285F4)
        ..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(_) => false;
}
