import 'package:delgo/data/home_lists/traditional_food_list.dart';
import 'package:delgo/data/models/restaurant_model.dart';
import 'package:delgo/features/home/page/category_detail_page.dart';
import 'package:flutter/material.dart';

import '../../../data/models/category_model.dart';

class CategoryListPage extends StatelessWidget {
  final List<CategoryModel> categories;
  final List<MilliyTaomModel> milliyModel;
  final List<RestaurantModel> restaurants;

  const CategoryListPage({
    super.key,
    required this.categories,
    required this.restaurants,
    required this.milliyModel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kategoriyalar")),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];

          return GestureDetector(
            onTap: () {
              // Milliy taomlarni filter qilish
              final categoryFoods = milliyModel
                  .where((f) => f.id == category.id)
                  .toList();

              // Restoranlarni filter qilish
              final categoryRestaurants = restaurants
                  .where((r) => r.categoryId == category.id)
                  .toList();

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CategoryDetailPage(
                    // category: category,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(category.imageUrl, height: 80),
                  const SizedBox(height: 8),
                  Text(
                    category.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
