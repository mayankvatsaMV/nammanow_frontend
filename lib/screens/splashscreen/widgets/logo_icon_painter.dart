import 'package:flutter/material.dart';

class LogoIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    _drawPin(canvas, cx, cy);
    _drawPinHole(canvas, cx, cy);
    _drawMiniSkyline(canvas, cx, cy);
  }

  void _drawPin(Canvas canvas, double cx, double cy) {
    final pinPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFF8C42), Color(0xFFE84393)],
      ).createShader(Rect.fromLTWH(cx - 14, cy - 18, 28, 36))
      ..style = PaintingStyle.fill;

    final pinPath = Path()
      ..moveTo(cx, cy + 16)
      ..cubicTo(cx - 2, cy + 12, cx - 14, cy + 2, cx - 14, cy - 6)
      ..arcToPoint(
        Offset(cx + 14, cy - 6),
        radius: const Radius.circular(14),
        largeArc: false,
      )
      ..cubicTo(cx + 14, cy + 2, cx + 2, cy + 12, cx, cy + 16)
      ..close();

    final glowPaint = Paint()
      ..color = const Color(0xFFFF6B35).withOpacity(0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    canvas.drawPath(pinPath, glowPaint);
    canvas.drawPath(pinPath, pinPaint);
  }

  void _drawPinHole(Canvas canvas, double cx, double cy) {
    canvas.drawCircle(
      Offset(cx, cy - 6),
      5.5,
      Paint()..color = const Color(0xFF0A0E27).withOpacity(0.85),
    );
  }

  void _drawMiniSkyline(Canvas canvas, double cx, double cy) {
    final skyPaint = Paint()
      ..color = Colors.white.withOpacity(0.9)
      ..style = PaintingStyle.fill;

    final buildings = [
      [cx - 8.0, cy - 3.0, 3.0, 5.0],
      [cx - 5.0, cy - 5.0, 3.0, 7.0],
      [cx - 2.0, cy - 4.0, 3.5, 6.0],
      [cx + 1.5, cy - 2.5, 3.0, 4.5],
      [cx + 4.5, cy - 4.0, 3.0, 6.0],
    ];

    canvas.save();
    canvas.clipPath(
      Path()
        ..addOval(Rect.fromCircle(center: Offset(cx, cy - 6), radius: 5.0)),
    );
    for (final b in buildings) {
      canvas.drawRect(Rect.fromLTWH(b[0], b[1], b[2], b[3]), skyPaint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}