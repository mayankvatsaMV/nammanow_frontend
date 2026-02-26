import 'dart:math' as math;
import 'package:flutter/material.dart';

class CitySkylinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final glowPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFFFF6B35).withOpacity(0.15),
          const Color(0xFFFF6B35).withOpacity(0.4),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final buildingPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: const [Color(0xFF2A1F5E), Color(0xFF1A0F3E)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    final frontPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: const [Color(0xFF1E1245), Color(0xFF120A30)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    final windowLitPaint = Paint()
      ..color = const Color(0xFFFF9F55).withOpacity(0.7);

    final windowDimPaint = Paint()
      ..color = const Color(0xFF7B6FD4).withOpacity(0.5);

    _drawBackgroundBuildings(canvas, size, glowPaint, buildingPaint);
    _drawWindows(canvas, size, windowLitPaint, windowDimPaint);
    _drawForegroundBuildings(canvas, size, frontPaint);
    _drawHorizonLine(canvas, size);
  }

  void _drawBackgroundBuildings(
      Canvas canvas, Size size, Paint glowPaint, Paint buildingPaint) {
    final w = size.width;
    final h = size.height;

    final buildings = [
      [0.0, w * 0.08, h * 0.55],
      [w * 0.07, w * 0.06, h * 0.45],
      [w * 0.12, w * 0.09, h * 0.72],
      [w * 0.20, w * 0.05, h * 0.50],
      [w * 0.24, w * 0.07, h * 0.62],
      [w * 0.30, w * 0.04, h * 0.38],
      [w * 0.33, w * 0.08, h * 0.80],
      [w * 0.40, w * 0.05, h * 0.55],
      [w * 0.44, w * 0.07, h * 0.68],
      [w * 0.50, w * 0.04, h * 0.48],
      [w * 0.53, w * 0.09, h * 0.75],
      [w * 0.61, w * 0.06, h * 0.52],
      [w * 0.66, w * 0.08, h * 0.65],
      [w * 0.73, w * 0.05, h * 0.42],
      [w * 0.77, w * 0.07, h * 0.70],
      [w * 0.83, w * 0.06, h * 0.58],
      [w * 0.88, w * 0.07, h * 0.50],
      [w * 0.94, w * 0.06, h * 0.44],
    ];

    for (final b in buildings) {
      final rect = Rect.fromLTWH(b[0], h - b[2], b[1], b[2]);
      canvas.drawRect(rect, glowPaint);
      canvas.drawRect(rect, buildingPaint);
    }
  }

  void _drawWindows(Canvas canvas, Size size, Paint lit, Paint dim) {
    final w = size.width;
    final h = size.height;
    final rand = math.Random(42);

    for (int i = 0; i < 120; i++) {
      final x = rand.nextDouble() * (w - 10) + 5;
      final y = rand.nextDouble() * (h * 0.75) + h * 0.05;
      canvas.drawRect(
        Rect.fromLTWH(x, y, 3, 4),
        rand.nextDouble() > 0.45 ? lit : dim,
      );
    }
  }

  void _drawForegroundBuildings(Canvas canvas, Size size, Paint paint) {
    final w = size.width;
    final h = size.height;

    final foreground = [
      [0.0, w * 0.15, h * 0.38],
      [w * 0.13, w * 0.10, h * 0.30],
      [w * 0.22, w * 0.13, h * 0.45],
      [w * 0.34, w * 0.08, h * 0.25],
      [w * 0.41, w * 0.14, h * 0.50],
      [w * 0.54, w * 0.10, h * 0.32],
      [w * 0.63, w * 0.13, h * 0.42],
      [w * 0.75, w * 0.10, h * 0.28],
      [w * 0.84, w * 0.16, h * 0.38],
    ];

    for (final b in foreground) {
      canvas.drawRect(
        Rect.fromLTWH(b[0], h - b[2], b[1], b[2]),
        paint,
      );
    }
  }

  void _drawHorizonLine(Canvas canvas, Size size) {
    final horizonPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          const Color(0xFFFF6B35).withOpacity(0.8),
          const Color(0xFFFFB347).withOpacity(0.9),
          const Color(0xFFFF6B35).withOpacity(0.8),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(0, size.height - 2),
      Offset(size.width, size.height - 2),
      horizonPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}