import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/data/home_lists/categories_list_home.dart';
import 'package:delgo/data/models/category_all_item.dart';
import 'package:delgo/data/models/category_item_model.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_item_card_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_item_information_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_section_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_show_bottom_sheet_dialog_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_tab_header_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/custom_sliver_app_bar.dart';
import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/info_item_widget.dart';
import 'package:delgo/features/home/widgets/category_detail_page_widget/tool_bar.dart';
import 'package:delgo/features/home/widgets/home_widgets/section_title_widget.dart';
import 'package:flutter/material.dart';

class TestEx extends StatefulWidget {
  const TestEx({super.key});

  @override
  State<TestEx> createState() => _CategoryDetailPageBigAllState();
}

class _CategoryDetailPageBigAllState extends State<TestEx> {
  final ScrollController scrollController = ScrollController();
  int selectedIndex = 0;

  late final List<CategorySection> sections;
  final List<GlobalKey> sectionKeys = [];

  @override
  void initState() {
    super.initState();

    sections = CategoryAllItem.categories.map((cat) {
      final items = CategoryAllItem.itemsByCategory[cat] ?? [];
      return CategorySection(title: cat, items: items.cast<CategoryItem>());
    }).toList();

    sectionKeys.addAll(List.generate(sections.length, (_) => GlobalKey()));

    scrollController.addListener(_updateSelectedIndex);
  }

  /// Scroll paytida aktiv tabni yangilash
  void _updateSelectedIndex() {
    double minOffset = double.infinity;
    int currentIndex = selectedIndex;

    for (int i = 0; i < sectionKeys.length; i++) {
      final keyContext = sectionKeys[i].currentContext;
      if (keyContext != null) {
        final box = keyContext.findRenderObject();
        if (box is RenderBox) {
          final offset = box.localToGlobal(Offset.zero).dy;

          // Ekranning yuqori qismiga eng yaqin sectionni aniqlash
          if (offset >= kToolbarHeight && offset < minOffset) {
            minOffset = offset;
            currentIndex = i;
          }
        }
      }
    }

    if (currentIndex != selectedIndex) {
      setState(() {
        selectedIndex = currentIndex;
      });
    }
  }

  /// Tab bosilganda scroll qilish
  void _scrollToSection(int index) {
    final keyContext = sectionKeys[index].currentContext;
    if (keyContext != null) {
      Scrollable.ensureVisible(
        keyContext,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(_updateSelectedIndex);
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenColor,
      body: CustomScrollView(
        controller: scrollController,
        slivers: [
          CustomSliverAppBar(
            selectedIndex: selectedIndex,
            categories:CategoriesListHome.categories,
            onCategorySelected: (index) {
              setState(() {
                selectedIndex = index;
              });
              _scrollToSection(index);
            },
            onBackTap: () => Navigator.pop(context),
          ),


          SliverToBoxAdapter(
            child: Center(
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

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const InfoItem(icon: Icons.timer, text: "40-55 daqiqa"),
                  const InfoItem(icon: Icons.star, text: "4.6 reyting"),
                  const InfoItem(icon: Icons.handshake, text: "Narxlar"),
                  const InfoItem(icon: Icons.info, text: "Xabar"),
                ],
              ),
            ),
          ),

          for (int i = 0; i < sections.length; i++) ...[
            SliverToBoxAdapter(
              child: Padding(
                key: sectionKeys[i],
                padding: const EdgeInsets.only(left: 8, top: 12),
                child: SectionTitle(sections[i].title),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final item = sections[i].items[index];
                  return GestureDetector(
                    onTap: () {
                      CategoryShowBottomSheetDialog.showItemInfo(
                        context,
                        item.name,
                        "An’anaviy o‘zbek palovi – mayin guruch, shirali sabzi va og‘izda eriydigan mol go‘shti bilan tayyorlanadi. Har bir luqmada milliy ta’mlar uyg‘unligi seziladi.",
                        item.imageUrl,
                        item.price,
                        '400-500g',
                      );
                    },
                    child: CategoryItemCard(
                      name: item.name,
                      price: item.price,
                      imageUrl: item.imageUrl,
                    ),
                  );
                }, childCount: sections[i].items.length),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.73,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }


}
