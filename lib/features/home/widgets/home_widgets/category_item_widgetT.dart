import 'package:delgo/domain/category_enties/category_entity.dart';
import 'package:flutter/material.dart';

class CategoryItemWidgetT extends StatelessWidget {
  final String name;
  final String imageUrl;
  final VoidCallback onTap;

  const CategoryItemWidgetT({
    super.key,
    required this.onTap, required this.name, required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                // boxShadow: [
                //   BoxShadow(
                //     color: Colors.grey.shade300,
                //     blurRadius: 6,
                //     spreadRadius: 2,
                //   ),
                // ],
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              name,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
