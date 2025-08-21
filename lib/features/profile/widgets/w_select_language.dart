import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/extensions/snackbar_extension.dart';
import 'package:flutter/material.dart';

class WSelectLanguage extends StatefulWidget {

  const WSelectLanguage({super.key,});

  @override
  State<WSelectLanguage> createState() => _WSelectLanguageState();
}

class _WSelectLanguageState extends State<WSelectLanguage> {
  late int _selectLanguage;

  @override
  void initState() {
    super.initState();
    _selectLanguage = 1;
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
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30.0),
                      child: Image.asset(
                        "assets/img/uzb_flag.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Text(
                    "o'zbekcha",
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
                    _selectLanguage = 1;
                  });
                },
                child: Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: BoxDecoration(
                    color: _selectLanguage == 1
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
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30.0),
                      child: Image.asset(
                        "assets/img/ru_flag.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Text(
                    "ruscha",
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
                    _selectLanguage = 2;
                  });
                },
                child: Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: BoxDecoration(
                    color: _selectLanguage == 2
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
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30.0),
                      child: Image.asset(
                        "assets/img/us_flag.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.0),
                  Text(
                    "inglizcha",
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
                    _selectLanguage = 3;
                  });
                },
                child: Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: BoxDecoration(
                    color: _selectLanguage == 3
                        ? AppColors.mainColor
                        : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(width: 1.0, color: AppColors.mainColor),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.0,),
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
                context.showSnackBarMessage("Til saqlandi $_selectLanguage");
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
