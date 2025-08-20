import 'package:delgo/core/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CategoryChipCardWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const CategoryChipCardWidget({
    super.key,
    required this.icon,
    required this.label,
    this.isSelected=false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Chip(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          avatar: Icon(
            icon,
            color: isSelected ? Colors.white : Colors.deepOrange,
            // color: isSelected ? Colors.white : AppColors.mainColor,
            size: 20,
          ),
          label: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          backgroundColor: isSelected ? AppColors.mainColor : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? AppColors.mainColor : Colors.grey.shade300,
            ),
          ),
          elevation: isSelected ? 1 : 0, // 🔹 tanlanganida biroz ko‘tarilgan effekt
        ),
      ),
    );
  }
}
