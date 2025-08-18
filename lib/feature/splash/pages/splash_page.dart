import 'dart:async';

import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/extensions/padding_extensions.dart';
import 'package:delgo/feature/auth/sign_up/pages/enter_phone_page.dart';
import 'package:delgo/feature/on_boarding/pages/on_boarding_page.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const EnterPhonePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainColor,
      body: Center(
        child: Image.asset(
          "assets/logo/delgo_logo.png",
        ).paddingSymmetric(horizontal: 24.0),
      ),
    );
  }
}
