import 'package:flutter/material.dart';

class CategoryModel {
  final IconData icon;
  final String label;

  const CategoryModel({
    required this.icon,
    required this.label,
  });
}

class CategoriesListHome {
  static List<CategoryModel> categories = [
    CategoryModel(icon: Icons.local_pizza, label: "Pizza"),
    CategoryModel(icon: Icons.fastfood, label: "Burger"),
    CategoryModel(icon: Icons.ramen_dining, label: "Sushi"),
    CategoryModel(icon: Icons.local_cafe, label: "Coffee"),
    CategoryModel(icon: Icons.icecream, label: "Ice Cream"),
    CategoryModel(icon: Icons.local_dining, label: "Steak"),
    CategoryModel(icon: Icons.local_bar, label: "Drinks"),
    CategoryModel(icon: Icons.breakfast_dining, label: "Breakfast"),
    CategoryModel(icon: Icons.local_florist, label: "Vegan"),
    CategoryModel(icon: Icons.cake, label: "Dessert"),
  ];
}
