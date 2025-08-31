import 'package:delgo/core/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CategoryTabHeader extends StatefulWidget {
  final List<String> categories;
  final int selectedIndex;
  final Function(int) onTap;

  const CategoryTabHeader({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  State<CategoryTabHeader> createState() => _CategoryTabHeaderState();
}

class _CategoryTabHeaderState extends State<CategoryTabHeader> {
  final ScrollController _scrollController = ScrollController();

  @override
  void didUpdateWidget(covariant CategoryTabHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 🔹 Agar tanlangan index o'zgarsa, avtomatik o'rtaga scroll bo'ladi
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _scrollToCenter(widget.selectedIndex);
    }
  }

  void _scrollToCenter(int index) {
    final itemWidth = 100.0; // taxminiy har bir item kengligi
    final screenWidth = MediaQuery.of(context).size.width;

    final offset =
        (index * (itemWidth + 12)) - (screenWidth / 2) + (itemWidth / 2);

    _scrollController.jumpTo(offset);

    // _scrollController.animateTo(
    //   offset.clamp(
    //     _scrollController.position.minScrollExtent,
    //     _scrollController.position.maxScrollExtent,
    //   ),
    //   duration: const Duration(milliseconds: 400),
    //   curve: Curves.easeInOut,
    // );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        scrollDirection: Axis.horizontal,
        itemCount: widget.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final isSelected = widget.selectedIndex == index;
          return GestureDetector(
            onTap: () => widget.onTap(index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.mainColor : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(32),
                boxShadow: isSelected
                    ? [
                  BoxShadow(
                    color: AppColors.mainColor.withOpacity(0.3),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  )
                ]
                    : [],
              ),
              child: Center(
                child: Text(
                  widget.categories[index],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight:
                    isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? Colors.white : AppColors.mainColor,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
