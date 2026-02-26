import 'package:flutter/material.dart';

class AppColors {
  // Base background (keep as is)
  static const Color bg = Color(0xFF0A0E27);

  // Elevated surfaces (improved depth contrast)
  static const Color bgCard = Color(0xFF151A3A);
  static const Color bgCardLight = Color(0xFF1E2452);

  // Glass effect base
  static const Color glass = Color(0x661A1F40); // semi transparent card
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color divider = Color(0x1AFFFFFF);      // very subtle

  // Accent
  static const Color orange = Color(0xFFFF6B35);
  static const Color orangeLight = Color(0xFFFF8C42);
  static const Color pink = Color(0xFFE84393);
  static const Color purple = Color(0xFF7B5FE4);
  static const Color blue = Color(0xFF3B82F6);
  static const Color green = Color(0xFF10B981);

  // Text
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB8C1EC);
  static const Color textMuted = Color(0xFF7C86B2);

  // Glow colors
  static const Color glowOrange = Color(0x33FF6B35);
  static const Color glowPurple = Color(0x337B5FE4);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [orange, pink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0A0E27), Color(0xFF0D1235)],
  );
}


