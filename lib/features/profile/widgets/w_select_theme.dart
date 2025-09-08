import 'package:delgo/core/extensions/snackbar_extension.dart';
import 'package:delgo/core/svg/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/colors/app_colors.dart';

class WSelectTheme extends StatefulWidget {
  const WSelectTheme({super.key});

  @override
  State<WSelectTheme> createState() => _WSelectThemeState();
}

class _WSelectThemeState extends State<WSelectTheme> {
  late int _selectTheme;

  @override
  void initState() {
    super.initState();
    _selectTheme = 1;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: AppColors.screenColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      child: Column(
        children: [
          Center(
            child: Container(
              width: 50,
              height: 5,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.coolGray,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    AppSvg.icNight,
                    width: 30,
                    height: 30,
                    colorFilter: ColorFilter.mode(
                      AppColors.mainColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Text(
                    "tungi",
                    style: TextStyle(
                      color: AppColors.mainColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectTheme = 1;
                  });
                },
                child: Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: BoxDecoration(
                    color: _selectTheme == 1
                        ? AppColors.mainColor
                        : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(width: 1.0, color: AppColors.mainColor),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    AppSvg.icLight,
                    width: 30,
                    height: 30,
                    colorFilter: ColorFilter.mode(
                      AppColors.mainColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Text(
                    "kunduzgi",
                    style: TextStyle(
                      color: AppColors.mainColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectTheme = 2;
                  });
                },
                child: Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: BoxDecoration(
                    color: _selectTheme == 2
                        ? AppColors.mainColor
                        : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(width: 1.0, color: AppColors.mainColor),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.0),
          SizedBox(
            width: double.infinity,
            height: 56.0,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                // button background
                foregroundColor: AppColors.whiteColor,
                splashFactory: InkRipple.splashFactory,
              ),
              onPressed: () {
                Navigator.pop(context);
                context.showSnackBarMessage("Mavzu saqlandi $_selectTheme");
              },
              child: Text(
                "Saqlash",
                style: TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
