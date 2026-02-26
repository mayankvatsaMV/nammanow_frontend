import 'package:flutter/material.dart';
import 'package:nammawave/screens/splashscreen/widgets/logo_icon_painter.dart';

class SplashLogo extends StatelessWidget {
  final double scaleValue;
  final double fadeValue;
  final double shimmerValue;

  const SplashLogo({
    super.key,
    required this.scaleValue,
    required this.fadeValue,
    required this.shimmerValue,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scaleValue,
      child: Opacity(
        opacity: fadeValue,
        child: Column(
          children: [
            _buildLogoMark(),
            const SizedBox(height: 24),
            _buildAppName(),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoMark() {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x40FFFFFF), Color(0x15FFFFFF)],
        ),
        border: Border.all(
          color: Colors.white.withOpacity(0.25),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B35).withOpacity(0.4),
            blurRadius: 40,
            spreadRadius: 5,
          ),
          BoxShadow(
            color: const Color(0xFF7B3FE4).withOpacity(0.3),
            blurRadius: 60,
            spreadRadius: 10,
          ),
        ],
      ),
      child: ClipOval(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.12),
                    Colors.white.withOpacity(0.05),
                  ],
                ),
              ),
            ),
            CustomPaint(
              size: const Size(60, 60),
              painter: LogoIconPainter(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppName() {
    return ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          stops: [
            (shimmerValue - 0.3).clamp(0.0, 1.0),
            shimmerValue.clamp(0.0, 1.0),
            (shimmerValue + 0.3).clamp(0.0, 1.0),
          ],
          colors: const [
            Color(0xFFFFFFFF),
            Color(0xFFFFE8CC),
            Color(0xFFFFFFFF),
          ],
        ).createShader(bounds);
      },
      child: const Text(
        'Namma City',
        style: TextStyle(
          color: Colors.white,
          fontSize: 42,
          fontWeight: FontWeight.w800,
          letterSpacing: -1.5,
          height: 1.0,
        ),
      ),
    );
  }
}