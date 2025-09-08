import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/features/home/widgets/home_widgets/section_title_widget.dart';
import 'package:flutter/material.dart';

class CategoryItemInformationWidget extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final int price;
  final String weight;

  const CategoryItemInformationWidget({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title),
          // Sarlavha
          // Text(
          //   title,
          //   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          // ),
          // SizedBox(height: 12),

          // Rasm yoki placeholder
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: imageUrl.isNotEmpty
                ? Image.network(
              imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 200,
                  width: double.infinity,
                  color: Colors.grey[300],
                  alignment: Alignment.center,
                  child: Icon(Icons.image_not_supported,
                      size: 50, color: Colors.grey[600]),
                );
              },
            )
                : Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[300],
              alignment: Alignment.center,
              child: Icon(Icons.image_not_supported,
                  size: 50, color: Colors.grey[600]),
            ),
          ),
          SizedBox(height: 16),

          // Tavsif
          Text(
            description,
            style: TextStyle(

                fontSize: 16, color: AppColors.mainColor),
          ),
          SizedBox(height: 20),

          // Narx va Og‘irlik
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Narxi: $price so'm",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.mainColor),
              ),
              Text(
                "Og'irligi: $weight",
                style: TextStyle(fontSize: 16, color: AppColors.mainColor),
              ),
            ],
          ),
          SizedBox(height: 20),

          // Buyurtma tugmasi
          SizedBox(

            height: 48,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainColor,
                padding: EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Add to Cart",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
