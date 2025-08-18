import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:flutter/material.dart';

class WInputText extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  const WInputText({
    super.key,
    required this.controller,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      width: double.infinity,
      height: 56.0,
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          hint: Text(
            hintText,
            style: TextStyle(
              color: AppColors.coolGray,
              fontSize: 16.0,
              fontFamily: Constants.exo,
            ),
          ),
          border: InputBorder.none,
        ),
        style: TextStyle(
          color: AppColors.softBlack,
          fontSize: 16.0,
          fontFamily: Constants.exo,
        ),
      ),
    );
  }
}
