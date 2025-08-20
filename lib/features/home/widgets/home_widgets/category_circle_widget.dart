import 'package:flutter/material.dart';

class CategoryCircleCard extends StatelessWidget {
  final int? id;
  final String imageUrl;
  final String title;
  final VoidCallback? onTap;

  const CategoryCircleCard({
    super.key,
    required this.imageUrl,
    required this.title,
    this.onTap, this.id,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 80,
        height: 120, // 🔹 majburiy balandlik berdik
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 36,
              child: ClipOval(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  width: 72,
                  height: 72,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );

  }
}
