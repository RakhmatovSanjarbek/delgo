import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/constants.dart';

class WLoadingButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isPressed;
  final String title;

  const WLoadingButton({
    super.key,
    required this.onPressed,
    this.isPressed = false,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56.0,
      child: ElevatedButton(
        onPressed: isPressed ? onPressed : null,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shadowColor: AppColors.blackColor.withOpacity(0.25),
          backgroundColor: isPressed
              ? AppColors.mainColor
              : AppColors.greyColor,
          foregroundColor: isPressed
              ? AppColors.whiteColor
              : AppColors.blackColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          textStyle: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            fontFamily: Constants.exo,
          ),
        ),
        child: Text(title),
      ),
    );
  }
}
