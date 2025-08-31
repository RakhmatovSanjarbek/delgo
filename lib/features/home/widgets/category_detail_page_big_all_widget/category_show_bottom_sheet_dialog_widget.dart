import 'package:delgo/features/home/widgets/category_detail_page_big_all_widget/category_item_information_widget.dart';
import 'package:flutter/material.dart';

class CategoryShowBottomSheetDialog{
  static void showItemInfo(
      BuildContext context,
      String title,
      String description,
      String imageUrl,
      int price,
      String weight,
      ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          maxChildSize: 0.7,
          minChildSize: 0.7,
          builder: (_, controller) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                controller: controller,
                child: CategoryItemInformationWidget(
                  title: title,
                  description: description,
                  imageUrl: imageUrl,
                  price: price,
                  weight: weight,
                ),
              ),
            );
          },
        );
      },
    );
  }
}