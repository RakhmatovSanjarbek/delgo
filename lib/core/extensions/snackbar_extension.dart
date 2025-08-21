import 'package:delgo/core/colors/app_colors.dart';
import 'package:flutter/material.dart';

extension SnackbarExtension on BuildContext {
  void showSnackBarMessage(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(
            color: AppColors.whiteColor,
            fontWeight: FontWeight.bold,
            fontSize: 16.0,
          ),
        ),
        backgroundColor: AppColors.mainColor,
      ),
    );
  }
}
