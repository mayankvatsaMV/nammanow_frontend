import 'dart:math' as math;
import 'package:flutter/material.dart';

class SplashBackground extends StatelessWidget {
  final double pulseValue;
  final Size screenSize;

  const SplashBackground({
    super.key,
    required this.pulseValue,
    required this.screenSize,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildGradientBase(),
        _buildSunriseGlow(),
        ..._buildStars(),
      ],
    );
  }

  Widget _buildGradientBase() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.0, 0.35, 0.65, 1.0],
          colors: [
            Color(0xFF0A0E27),
            Color(0xFF1A1040),
            Color(0xFF2D1B5E),
            Color(0xFF1A0A2E),
          ],
        ),
      ),
    );
  }

  Widget _buildSunriseGlow() {
    return Positioned(
      bottom: screenSize.height * 0.28,
      left: 0,
      right: 0,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.bottomCenter,
            radius: 1.2,
            colors: [
              const Color(0xFFFF6B35).withOpacity(0.6),
              const Color(0xFFFF8C42).withOpacity(0.3),
              const Color(0xFFFFB347).withOpacity(0.15),
              Colors.transparent,
            ],
            stops: const [0.0, 0.3, 0.6, 1.0],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildStars() {
    return List.generate(40, (i) {
      final rand = math.Random(i * 13);
      final opacity = (0.3 + rand.nextDouble() * 0.6) *
          (0.5 + 0.5 * math.sin(pulseValue * math.pi * 2 + i));

      return Positioned(
        top: rand.nextDouble() * screenSize.height * 0.55,
        left: rand.nextDouble() * screenSize.width,
        child: Opacity(
          opacity: opacity.clamp(0.0, 1.0),
          child: Container(
            width: rand.nextDouble() * 2.5 + 0.5,
            height: rand.nextDouble() * 2.5 + 0.5,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
      );
    });
  }
}