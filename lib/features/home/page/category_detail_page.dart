import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/data/home_lists/traditional_food_list.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_show_bottom_sheet_dialog_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_widget/category_milliy_food_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/info_item_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_widget/tool_bar.dart';
import 'package:delgo/features/home/widgets/home_widgets/section_title_widget.dart';
import 'package:flutter/material.dart';
import '../../../data/models/category_model.dart';

class CategoryDetailPage extends StatefulWidget {

  const CategoryDetailPage({super.key});

  @override
  State<CategoryDetailPage> createState() => _CategoryDetailPageState();
}

class _CategoryDetailPageState extends State<CategoryDetailPage> {
  late MilliyTaomModel milliyTaomModel;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenColor,

      body: CustomScrollView(
        slivers: [
        SliverAppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.screenColor,
        pinned: true,
        expandedHeight: 125,
        toolbarHeight: 60,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadiusDirectional.only(
            bottomEnd: Radius.elliptical(300, 28),
            bottomStart: Radius.elliptical(300, 28),
          ),
        ),
        flexibleSpace: LayoutBuilder(
          builder: (context, constraints) {
            // eng yuqori balandlik
            // final expandedHeight = 125;
            // Hozirgi balandlik
            final currentHeight = constraints.biggest.height;

            // scroll bo‘lganda "title" chiqsin
            final showTitle = currentHeight <= kToolbarHeight + 40;

            return FlexibleSpaceBar(
              centerTitle: true,
              title: showTitle ? SectionTitle('Milliy Taomlar') : null,
              collapseMode: CollapseMode.pin,
              background: ClipPath(
                clipper: TopArcClipper(),
                child:Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      "https://wizabroad.com/uzbekistan/wp-content/uploads/sites/2/2024/11/Food-Options-for-International-Students-in-Uzbekistan.jpg",
                      fit: BoxFit.cover,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.1),
                            Colors.black.withOpacity(0.1),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 10,
                      top: 32,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: CircleAvatar(
                          backgroundColor: AppColors.screenColor,
                          child: Icon(Icons.arrow_back, color: AppColors.mainColor),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      top: 32,
                      child: GestureDetector(
                        onTap: () {},
                        child: CircleAvatar(
                          backgroundColor: AppColors.screenColor,
                          child: Icon(Icons.search, color: AppColors.mainColor),
                        ),
                      ),
                    ),
                  ],
                )

              ),
            );
          },
        ),
      ),

        SliverToBoxAdapter(
          child: Center(child: SectionTitle('Milliy Taomlar')),
        ),

        SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  InfoItem(icon: Icons.timer, text: "40-55 daqiqa"),
                  InfoItem(icon: Icons.star, text: "4.6 reyting"),
                  InfoItem(icon: Icons.handshake, text: "Narxlar"),
                  InfoItem(icon: Icons.info, text: "Xabar"),
                ],
              ),
            ),
          ),

          // 🔹 Banner / aksiya
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.mainColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "1+1 aksiyasi — Ikkinchi taom sovg‘a!\nBatafsil ma’lumot olish uchun bosing ",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    Icon(Icons.next_plan_outlined, color: AppColors.whiteColor,size: 36,),

                  ],
                ),
              ),
            ),
          ),

          // 🔹 GridView - taomlar ro‘yxati
          // SliverPadding(
          //   padding: const EdgeInsets.all(8.0),
          //   sliver: SliverToBoxAdapter(
          //     child: SectionTitle("Milliy Taomlar"),
          //   ),
          // ),

          SliverPadding(
            padding: const EdgeInsets.all(12),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final food = TraditionalFoodList.milliyTaomlar[index];
                  return GestureDetector(
                    onTap: (){
                      CategoryShowBottomSheetDialog.showItemInfo(context, milliyTaomModel.name , "Qo‘y go‘shti yoki mol go‘shtidan tayyorlanadi.Maxsus marinad qilingan go‘sht temir cho‘plarga tizilib, ko‘mirda pishiriladi.Yoniga piyoz, tomat sousi va non beriladi.", milliyTaomModel.imageUrl, 40000, '500-600g');
                    },
                    child: CategoryMilliyFoodWidget(
                      milliyTaomModel: MilliyTaomModel.fromMap(food),
                    ),
                  );
                },
                childCount: TraditionalFoodList.milliyTaomlar.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.65,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 🔹 InfoItem widgeti (icon + matn)
class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.deepPurple, size: 28),
        const SizedBox(height: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
