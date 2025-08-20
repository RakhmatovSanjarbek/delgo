import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/data/home_lists/traditional_food_list.dart';
import 'package:flutter/material.dart';

class CategoryMilliyFoodWidget extends StatelessWidget {
  final MilliyTaomModel milliyTaomModel;

  const CategoryMilliyFoodWidget({super.key, required this.milliyTaomModel});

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
                child: Image.network(
                  milliyTaomModel.imageUrl,
                  height: 170,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              /// ➕ tugma
              Positioned(
                right: 3,
                bottom:4,
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: AppColors.mainColor,
                        content: Text("${milliyTaomModel.name} savatga qo‘shildi"),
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
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${milliyTaomModel.price} so'm",
                  style: const TextStyle(
                    color: AppColors.mainColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 6),

                Text(
                  milliyTaomModel.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

