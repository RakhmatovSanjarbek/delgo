import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/data/home_lists/categories_list_home.dart';
import 'package:delgo/data/models/category_all_item.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_tab_header_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_widget/tool_bar.dart';
import 'package:flutter/material.dart';



class CustomSliverAppBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onCategorySelected;
  final VoidCallback onBackTap;
  final VoidCallback? onSearchTap;
  final List<CategoryModel> categories;

  const CustomSliverAppBar({
    super.key,
    required this.selectedIndex,
    required this.onCategorySelected,
    required this.onBackTap,
    required this.categories, this.onSearchTap,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.screenColor,
      pinned: true,
      expandedHeight: 180,
      toolbarTextStyle: const TextStyle(color: Colors.white),
      toolbarHeight: 124,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final currentHeight = constraints.biggest.height;
          final showTitle = currentHeight <= kToolbarHeight + 100;

          return FlexibleSpaceBar(
            centerTitle: true,
            collapseMode: CollapseMode.pin,
            title: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (showTitle)
                  Container(
                    alignment: Alignment.center,
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.1,
                    decoration: BoxDecoration(
                      color: AppColors.screenColor,
                      borderRadius: const BorderRadiusDirectional.only(
                        bottomEnd: Radius.elliptical(300, 28),
                        bottomStart: Radius.elliptical(300, 28),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.screenColor,
                          spreadRadius: 1,
                          offset: const Offset(0, 0.1),
                        ),
                      ],
                    ),
                    child: const Padding(
                      padding: EdgeInsets.only(top: 12.0),
                      child: Text(
                        'Hammasi shu yerda !!!',
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                if (showTitle)
                  CategoryTabHeader(
                    categories: CategoryAllItem.categories,
                    selectedIndex: selectedIndex,
                    onTap: (index) => onCategorySelected(index),
                  ),
              ],
            ),
            background: Stack(
              children: [
                ClipPath(
                  clipper: TopArcClipper(),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        "https://hips.hearstapps.com/hmg-prod/images/766/healthyfoodsnoteveryday-main-1508848485.jpg",
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.2),
                              Colors.black.withOpacity(0.1),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 10,
                  top: 32,
                  child: GestureDetector(
                    onTap: onBackTap,
                    child: const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.arrow_back, color: AppColors.mainColor),
                    ),
                  ),
                ),
                const Positioned(
                  right: 10,
                  top: 32,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.search, color: AppColors.mainColor),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
