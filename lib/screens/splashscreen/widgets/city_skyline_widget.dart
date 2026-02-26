import 'package:flutter/material.dart';
import 'package:nammawave/screens/splashscreen/widgets/city_skyline_painter.dart';

class CitySkylineWidget extends StatelessWidget {
  final double slideValue;

  const CitySkylineWidget({super.key, required this.slideValue});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, slideValue),
      child: Opacity(
        opacity: (1 - slideValue / 80).clamp(0.0, 1.0),
        child: SizedBox(
          height: 180,
          child: CustomPaint(
            painter: CitySkylinePainter(),
            size: const Size(double.infinity, 180),
          ),
        ),
      ),
    );
  }
}