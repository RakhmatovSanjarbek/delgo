import 'package:delgo/core/colors/app_colors.dart';
import 'package:flutter/material.dart';

class InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onTap;


  const InfoItem({super.key, required this.icon, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
               radius: 32,
               backgroundColor: AppColors.circleColor,
              child: Icon(icon, color: AppColors.mainColor, size: 22)),
          const SizedBox(height: 4),
          Text(
            text,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
