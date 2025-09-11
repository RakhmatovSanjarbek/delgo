import 'package:delgo/core/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CategoryChipCardWidget extends StatelessWidget {
  final String image;
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const CategoryChipCardWidget({
    super.key,
    required this.image,
    required this.label,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.mainColor : Colors.white,
            borderRadius: BorderRadius.circular(54),
            border: Border.all(
              color: isSelected ? AppColors.mainColor : Colors.grey.shade300,
            ),
            boxShadow: [
              if (isSelected)
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                )
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: Image.network(
                  image,
                  width: 56,// 🔹 katta qilsa bo‘ladi (50 ham qo‘yishingiz mumkin)
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    Icons.image_not_supported,
                    size: 28,
                    color: isSelected ? Colors.white : Colors.deepOrange,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

