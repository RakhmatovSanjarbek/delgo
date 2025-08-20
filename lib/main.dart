import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/features/home/page/home_page.dart';
import 'package:delgo/features/splash/pages/splash_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Delgo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        fontFamily: Constants.exo
      ),
      home: SplashPage(),
    );
  }
}
