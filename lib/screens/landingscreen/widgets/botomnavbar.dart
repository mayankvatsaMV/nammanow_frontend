import 'package:flutter/material.dart';
import 'package:nammawave/themes/apptheme.dart';

class NammaBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const NammaBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          /// Bottom Bar Background
          Container(
            height: 90,
            decoration: BoxDecoration(
              color: AppColors.bgCard,
              border: Border(
                top: BorderSide(color: AppColors.glassBorder),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(child: _buildNavItem(Icons.home_rounded, "Home", 0)),
                Expanded(child: _buildNavItem(Icons.location_on_rounded, "Map", 1)),
                const SizedBox(width: 80), // space for center button
                Expanded(child: _buildNavItem(Icons.confirmation_number_rounded, "My Events", 3)),
                Expanded(child: _buildNavItem(Icons.person_rounded, "Profile", 4)),
              ],
            ),
          ),

          /// Center Create Button (Perfectly Centered)
          Positioned(
            bottom: 20,
            child: GestureDetector(
              onTap: () => onTap(2),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: currentIndex == 2 ? 72 : 68,
                width: currentIndex == 2 ? 72 : 68,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.primaryGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.orange.withOpacity(0.6),
                      blurRadius: 20,
                      spreadRadius: currentIndex == 2 ? 4 : 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 250),
              child: Icon(
                icon,
                size: isSelected ? 28 : 24,
                color: isSelected
                    ? AppColors.orange
                    : AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(
                fontSize: isSelected ? 13 : 12,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? AppColors.textPrimary
                    : AppColors.textMuted,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}