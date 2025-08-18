import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/features/auth/sign_up/pages/enter_phone_page.dart';
import 'package:delgo/features/on_boarding/widgets/w_on_boarding.dart';
import 'package:flutter/material.dart';

import '../widgets/w_introduction.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  final List<WIntroduction> list = [
    WIntroduction(
      lottieUrl: "assets/lottie/order_food.json",
      title: "🍔 Sevimli ovqatingizni tanlang",
      subTitle:
          "DELGO orqali shahardagi eng yaxshi restoranlardan ovqatlarni toping va bir necha soniyada buyurtma bering.",
    ),
    WIntroduction(
      lottieUrl: "assets/lottie/delivery_food.json",
      title: "⚡ Tez va ishonchli yetkazib berish",
      subTitle:
          "Buyurtmangizni professional kuryerlar qisqa vaqt ichida eshigingizgacha yetkazib berishadi.",
    ),
    WIntroduction(
      lottieUrl: "assets/lottie/food_beverage.json",
      title: "🎉 Qulaylikdan zavqlaning",
      subTitle:
          "Birgina bosish orqali buyurtma qiling, tezkor yetkazib berishni kuting va ortga suyanib dam oling — DELGO barchasini hal qiladi!",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WOnBoarding(
        introductionList: list,
        onTapSkipButton: () => Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => EnterPhonePage()),
        ),
        backgroudColor: AppColors.screenColor,
        foregroundColor: AppColors.mainColor,
        skipTextStyle: TextStyle(
          fontSize: 14.0,
          color: AppColors.mainColor,
          fontWeight: FontWeight.bold,
          fontFamily: Constants.exo
        ),
      ),
    );
  }
}
