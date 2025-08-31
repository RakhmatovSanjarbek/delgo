import 'package:delgo/data/models/category_item_model.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_item_card_widget.dart';
import 'package:flutter/material.dart';


class CategorySection extends StatelessWidget {
  final String title;
  final List<CategoryItem> items;

  const CategorySection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Kategoriya nomi
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),

        /// Itemlar
        ...items.map(
              (item) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: CategoryItemCard(
              name: item.name,
              imageUrl: item.imageUrl,
              price: item.price,
            ),
          ),
        ),
      ],
    );
  }
}
