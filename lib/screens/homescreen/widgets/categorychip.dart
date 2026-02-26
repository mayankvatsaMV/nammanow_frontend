import 'package:flutter/material.dart';
import 'package:nammawave/themes/apptheme.dart';

// ── Data model ────────────────────────────────────────────────────────────────
class CategoryChipData {
  final String label;
  final String icon; // emoji or you can swap to IconData

  const CategoryChipData({required this.label, required this.icon});
}

// ── Default categories (matching the design) ──────────────────────────────────
const List<CategoryChipData> defaultCategories = [
  CategoryChipData(label: 'Music',    icon: '🎵'),
  CategoryChipData(label: 'Tech',     icon: '💼'),
  CategoryChipData(label: 'Party',    icon: '🔥'),
  CategoryChipData(label: 'Fitness',  icon: '💪'),
  CategoryChipData(label: 'Open',     icon: '👤'),
  CategoryChipData(label: 'Food',     icon: '🍕'),
  CategoryChipData(label: 'Art',      icon: '🎨'),
  CategoryChipData(label: 'Sports',   icon: '⚽'),
  CategoryChipData(label: 'Comedy',   icon: '🎤'),
  CategoryChipData(label: 'Networking', icon: '🤝'),
];

// ── Widget function ───────────────────────────────────────────────────────────
Widget categoryChips({
  required String selectedCategory,
  required ValueChanged<String> onCategoryChanged,
  List<CategoryChipData> categories = defaultCategories,
}) {
  return SizedBox(
    height: 38,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final cat = categories[index];
        final isSelected = selectedCategory == cat.label;

        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () => onCategoryChanged(cat.label),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                // Selected: gradient fill. Unselected: glass pill.
                gradient: isSelected ? AppColors.primaryGradient : null,
                color: isSelected ? null : AppColors.glass,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : AppColors.glassBorder,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.orange.withOpacity(0.45),
                          blurRadius: 12,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(cat.icon, style: const TextStyle(fontSize: 12)),
                  const SizedBox(width: 5),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 220),
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      letterSpacing: 0.2,
                    ),
                    child: Text(cat.label),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}