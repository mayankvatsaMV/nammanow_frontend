import 'package:flutter/material.dart';

class SplashTagline extends StatelessWidget {
  final double fadeValue;
  final double slideValue;

  const SplashTagline({
    super.key,
    required this.fadeValue,
    required this.slideValue,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, slideValue),
      child: Opacity(
        opacity: fadeValue,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48),
          child: Text(
            "What's happening in Namma city — right now.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.65),
              fontSize: 15,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.2,
              height: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}