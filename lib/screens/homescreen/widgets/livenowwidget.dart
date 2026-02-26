import 'package:flutter/material.dart';
import 'package:nammawave/themes/apptheme.dart';

Widget liveNowBanner({
  required int eventCount,
  required Animation<double> pulseAnimation,
  VoidCallback? onTap,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.glass,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.glassBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Pulsing orange dot
            AnimatedBuilder(
              animation: pulseAnimation,
              builder: (_, __) => Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.orange,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.orange
                          .withOpacity(0.3 + 0.5 * pulseAnimation.value),
                      blurRadius: 4 + 8 * pulseAnimation.value,
                      spreadRadius: 1 + 2 * pulseAnimation.value,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 10),

            // Text
            Text(
              'LIVE NOW ($eventCount events happening)',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}