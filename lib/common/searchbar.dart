import 'package:flutter/material.dart';
import 'package:nammawave/themes/apptheme.dart';

class GlassSearchBar extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final IconData icon;
  final TextEditingController? controller;

  const GlassSearchBar({
    Key? key,
    required this.hintText,
    this.onChanged,
    this.onTap,
    this.icon = Icons.search_rounded,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height*0.05,
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.glassBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.glowOrange,
            blurRadius: 25,
            spreadRadius: 1,
          ),
        ],
      ),
      child: SearchBar(
        controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        backgroundColor:
            WidgetStateProperty.all(Colors.transparent),
        elevation: WidgetStateProperty.all(0),
        hintText: hintText,
        leading: Icon(
          icon,
          color: AppColors.textMuted,
        ),
        hintStyle: WidgetStateProperty.all(
          const TextStyle(
            color: AppColors.textMuted,
            fontWeight: FontWeight.w400,
          ),
        ),
        textStyle: WidgetStateProperty.all(
          const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
