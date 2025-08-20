import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: TextStyle(
          // color: AppColors.mainColor,
          fontSize: 20,
          fontStyle: FontStyle.italic,
          fontFamily: Constants.exo,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
