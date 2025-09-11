import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/data/home_lists/categories_list_home.dart'
    hide CategoryModel;
import 'package:delgo/data/home_lists/category_list_home.dart';
import 'package:delgo/data/home_lists/popular_promotions_list.dart';
import 'package:delgo/data/home_lists/restaurant_list.dart';
import 'package:delgo/data/home_lists/traditional_food_list.dart';
import 'package:delgo/features/home/blocs/category_blocs/category_bloc.dart';
import 'package:delgo/features/home/page/category_detail_page.dart';
import 'package:delgo/features/home/page/test_ex.dart';
import 'package:delgo/features/home/widgets/home_widgets/category_circle_widget.dart';
import 'package:delgo/features/home/widgets/home_widgets/category_item_widgetT.dart';
import 'package:delgo/features/home/widgets/home_widgets/chip_card_widget.dart';
import 'package:delgo/features/home/widgets/home_widgets/popular_list_widget.dart';
import 'package:delgo/features/home/widgets/home_widgets/restaurant_list.dart';
import 'package:delgo/features/home/widgets/home_widgets/section_title_widget.dart';
import 'package:delgo/features/home/widgets/home_widgets/traditional_food_card.dart';
import 'package:flutter/material.dart';
import 'package:delgo/features/home/page/category_detail_page_big_all.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController textController = TextEditingController();
  final category = CategoryListHomeCircle().category;


  int isSelectedIndex = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenColor,
      appBar: AppBar(
        backgroundColor: AppColors.screenColor,
        title: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Text(
            "Delgo",
            style: TextStyle(
              color: AppColors.mainColor,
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
                label: Text("2"),
                child: Icon(
                  Icons.shopping_cart,
                  color: AppColors.mainColor,
                  size: 26,
                ),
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
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: textController,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    // vertical: 20,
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
                    borderSide: BorderSide(color: Colors.grey, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(32),
                    borderSide: BorderSide(
                      color: AppColors.mainColor,
                      width: 1,
                    ),
                  ),
                ),
              ),
            ),

            // ('Kategoriyalar'),
            BlocBuilder<CategoryBloc, CategoryState>(
              builder: (context, state) {
                if (state is Loading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is Loaded) {
                  final categories = state.categoriesM; // ✅ Bloc-dan kelgan data
                  return SizedBox(
                    height: 48,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        return CategoryChipCardWidget(
                          image: category.image ?? "", // 🔹 API'dan kelgan rasm
                          label: category.name,           // 🔹 API'dan kelgan nom
                          isSelected: isSelectedIndex == index,
                          onTap: () {
                            setState(() {
                            });
                          },
                        );
                      },
                    ),
                  );
                } else if (state is Error) {
                  return Center(child: Text(" error"));
                }
                return const SizedBox.shrink();
              },
            ),

            SectionTitle("Tanlovlar"),
            // apidan
            BlocBuilder<CategoryBloc, CategoryState>(
              builder: (context, state) {
                return state.when(
                  initial: () =>
                  const Center(
                      child: Text("Boshlash uchun yuklash tugmasini bosing")),
                  loading: () =>
                  const Center(child: CircularProgressIndicator()),
                  loaded: (categories) =>
                      SizedBox(
                        height: 136,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          // physics: NeverScrollableScrollPhysics(),
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            final category = categories[index];
                            return CategoryItemWidgetT(
                              name: category.name,
                              imageUrl: category.image,
                              onTap: () {},
                            );
                          },
                        ),
                      ),
                  error: (msg) => Center(child: Text(msg)),
                );
              },
            ),


            SizedBox(height: 16),
            GridView.count(
              childAspectRatio: 0.9,
              crossAxisCount: 4,
              // 1 qatorda 4 ta
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: category.map((cat) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(
                        builder: (context) =>
                            CategoryDetailPage()));
                  },
                  child: CategoryCircleCard(
                    imageUrl: cat.imageUrl,
                    title: cat.title,
                  ),
                );
              }).toList(),
            ),


            SectionTitle("Chegirmalar"),
            SizedBox(
              height: 230,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: PopularPromotionsList.promotions.length,
                itemBuilder: (context, index) {
                  final promotion = PopularPromotionsList.promotions[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) =>
                              TestEx()));
                    },
                    child: SizedBox(
                      width: 280,
                      child: PromotionCard(
                        imageUrl: promotion["imageUrl"].toString(),
                        title: promotion['title'].toString(),
                        description: promotion['description'].toString(),
                        discount: promotion['discount'].toString(),
                        validUntil: promotion['validUntil'].toString(),
                      ),
                    ),
                  );
                },
              ),
            ),


            SectionTitle('Milliy Taomlar'),
            SizedBox(
              height: 280,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: TraditionalFoodList.milliyTaomlar.length,
                itemBuilder: (context, index) {
                  final milliyFood = TraditionalFoodList.milliyTaomlar[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context) => CategoryDetailPage()));
                    },
                    child: SizedBox(
                      width: 320,
                      child: MilliyTaomCard(
                        taom: MilliyTaomModel.fromMap(
                            milliyFood), // Modelni uzatamiz
                      ),
                    ),
                  );
                },
              ),
            ),

            SectionTitle("Restoranlar"),
            ListView.builder(
              shrinkWrap: true,
              // balandlikni o‘zi o‘lchasin
              physics: NeverScrollableScrollPhysics(),
              // ichida scroll bo‘lmasin
              itemCount: Restaurants.restaurants.length,
              itemBuilder: (context, index) {
                final r = Restaurants.restaurants[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(
                        builder: (context) => TestEx()));
                  },
                  child: RestaurantCard(
                    name: r["name"],
                    imageUrl: r["imageUrl"],
                    categories: r["categories"],
                    rating: r["rating"],
                    deliveryTime: r["deliveryTime"],
                    location: r["location"],
                    workingHours: r["workingHours"],
                    freeDelivery: r["freeDelivery"],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
