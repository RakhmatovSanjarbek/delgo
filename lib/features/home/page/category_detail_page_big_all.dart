// import 'package:delgo/core/colors/app_colors.dart';
// import 'package:delgo/data/models/category_all_item.dart';
// import 'package:delgo/data/models/category_item_model.dart';
// import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_item_card_widget.dart';
// import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_section_widget.dart';
// import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_tab_header_widget.dart';
// import 'package:delgo/features/home/widgets/home_widgets/section_title_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
//
// class CategoryDetailPageBigAll extends StatefulWidget {
//   const CategoryDetailPageBigAll({super.key});
//
//   @override
//   State<CategoryDetailPageBigAll> createState() => _CategoryDetailPageBigAllState();
// }
//
// class _CategoryDetailPageBigAllState extends State<CategoryDetailPageBigAll> {
//   final ItemScrollController itemScrollController = ItemScrollController();
//   final ItemPositionsListener itemPositionsListener =
//   ItemPositionsListener.create();
//
//   int selectedIndex = 0;
//
//   late final List<CategorySection> sections;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // sections yaratish
//     sections = CategoryAllItem.categories.map((cat) {
//       final items = CategoryAllItem.itemsByCategory[cat] ?? [];
//       return CategorySection(title: cat, items: items.cast<CategoryItem>());
//     }).toList();
//
//     itemPositionsListener.itemPositions.addListener(() {
//       final positions = itemPositionsListener.itemPositions.value;
//       if (positions.isNotEmpty) {
//         final firstVisible = positions
//             .where((e) => e.itemLeadingEdge >= 0)
//             .reduce((min, e) => e.index < min.index ? e : min);
//         setState(() {
//           selectedIndex = firstVisible.index;
//         });
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.screenColor,
//         automaticallyImplyLeading: false,
//         toolbarHeight: 120, // 2x balandlik
//         titleSpacing: 0,
//         shape: RoundedRectangleBorder(
//             borderRadius: const BorderRadiusDirectional.only(
//               bottomEnd: Radius.elliptical(300, 28),
//               bottomStart: Radius.elliptical(300, 28),
//             )
//         ),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             const Padding(
//               padding: EdgeInsets.only(left: 16, bottom: 8),
//               child: Text(
//                 'Hammasi shu yerda !!!',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//             ),
//             CategoryTabHeader(
//               categories: CategoryAllItem.categories,
//               selectedIndex: selectedIndex,
//               onTap: (index) {
//                 setState(() {
//                   selectedIndex = index;
//                 });
//                 itemScrollController.scrollTo(
//                   index: index,
//                   duration: const Duration(milliseconds: 400),
//                   curve: Curves.easeInOut,
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//
//       body: Column(
//         children: [
//           Expanded(
//             child: ScrollablePositionedList.builder(
//               itemCount: sections.length,
//               itemBuilder: (context, index) {
//                 final section = sections[index];
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 8.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(left: 8.0),
//                         child: SectionTitle(section.title),
//                       ),
//                       GridView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         gridDelegate:
//                         const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           mainAxisSpacing: 12,
//                           crossAxisSpacing: 12,
//                           childAspectRatio: 0.65,
//                         ),
//                         itemCount: section.items.length,
//                         itemBuilder: (context, itemIndex) {
//                           final item = section.items[itemIndex];
//                           return CategoryItemCard(
//                             name: item.name,
//                             price: item.price,
//                             imageUrl: item.imageUrl,
//                           );
//                         },
//                       ),
//                     ],
//                   ),
//                 );
//               },
//               itemScrollController: itemScrollController,
//               itemPositionsListener: itemPositionsListener,
//             ),
//           ),
//         ],
//       ),
//
//     );
//   }
// }
