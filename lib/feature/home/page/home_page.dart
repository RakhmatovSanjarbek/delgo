import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/data/home_lists/popular_promotions_list.dart';
import 'package:delgo/data/home_lists/restaurant_list.dart';
import 'package:delgo/feature/home/widgets/chip_card_widget.dart';
import 'package:delgo/feature/home/widgets/popular_list_widget.dart';
import 'package:delgo/feature/home/widgets/restaurant_list.dart';
import 'package:delgo/feature/home/widgets/section_title_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenColor,
      appBar: AppBar(
        backgroundColor: AppColors.screenColor,
        title: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Text(
            "Delgo",
            style: TextStyle(
              fontFamily: Constants.exo,
              fontSize: 28,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: IconButton(
              icon: Badge(
                label: Text("2"), // savatdagi mahsulotlar soni
                child: Icon(Icons.shopping_cart),
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: textController,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    // vertical: 20, // balandlikni oshiradi
                  ),
                  filled: true,
                  fillColor: Colors.white54,
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  hintText: "Qidiruv",
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(32),
                    borderSide: BorderSide(
                      color: Colors.grey, // oddiy holatda
                      width: 1,
                    ),
                  ),
                  // bosilganda border
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(32),
                    borderSide: BorderSide(
                      color: AppColors.mainColor, // bosilganda rang
                      width: 1,
                    ),
                  ),
                ),
              ),
            ),

            // 🏷️ Kategoriyalar
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CategoryChip(icon: Icons.local_pizza, label: "Pizza"),
                  CategoryChip(icon: Icons.fastfood, label: "Burger"),
                  CategoryChip(icon: Icons.ramen_dining, label: "Sushi"),
                  CategoryChip(icon: Icons.local_cafe, label: "Coffee"),
                ],
              ),
            ),

            //            🍽️ Popular ovqatlar
            SectionTitle("Mashhur taomlar"),

            // PopularFoodList(),
            SizedBox(
              height: 230,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: PopularPromotionsList.promotions.length,
                itemBuilder: (context, index) {
                  final promotion = PopularPromotionsList.promotions[index];
                  return SizedBox(
                    width: 280,
                    child: PromotionCard(
                      imageUrl: promotion["imageUrl"].toString(),
                      title: promotion['title'].toString(),
                      description: promotion['description'].toString(),
                      discount: promotion['discount'].toString(),
                      validUntil: promotion['validUntil'].toString(),
                    ),
                  );
                },
              ),
            ),

            // 🏬 Restoranlar
            SectionTitle("Restoranlar"),
            ListView.builder(
              shrinkWrap: true,
              // balandlikni o‘zi o‘lchasin
              physics: NeverScrollableScrollPhysics(),
              // ichida scroll bo‘lmasin
              itemCount: Restaurants.restaurants.length,
              itemBuilder: (context, index) {
                final r = Restaurants.restaurants[index];
                return RestaurantCard(
                  name: r["name"],
                  imageUrl: r["imageUrl"],
                  categories: r["categories"],
                  rating: r["rating"],
                  deliveryTime: r["deliveryTime"],
                  location: r["location"],
                  workingHours: r["workingHours"],
                  freeDelivery: r["freeDelivery"],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
