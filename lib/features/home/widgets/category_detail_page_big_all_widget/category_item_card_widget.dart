import 'package:delgo/core/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CategoryItemCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final int price;
  final int? weight;

  const CategoryItemCard({
    super.key,

    required this.name,
    required this.imageUrl,
    required this.price,
    this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: imageUrl.isNotEmpty
                    ? Image.network(
                  imageUrl,
                  height: 170,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Rasm yuklanmasa ham joyni saqlab qoladi
                    return Container(
                      height: 170,
                      width: double.infinity,
                      color: AppColors.mainColor.withOpacity(0.1),
                      child: const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                    );
                  },
                )
                    : Container(
                  height: 170,
                  width: double.infinity,
                  color: AppColors.mainColor.withOpacity(0.1),
                  child: const Icon(Icons.image, size: 50, color: Colors.grey),
                ),
              ),

              /// ➕ tugma
              Positioned(
                right: 3,
                bottom: 4,
                child: GestureDetector(
                  onTap: () {


                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: AppColors.mainColor,
                        content: Text("$name savatga qo‘shildi"),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.whiteColor,
                    child: const Icon(Icons.add, color: AppColors.mainColor),
                  ),
                ),
              ),
            ],
          ),

          /// 📄 Ma'lumot
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$price so'm",
                    style: const TextStyle(
                      color: AppColors.mainColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    name,
                    style: const TextStyle(
                      color: AppColors.mainColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
