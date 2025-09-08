import 'dart:async';

import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/core/extensions/padding_extensions.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _initApp();
  }

  Future<void> _initApp() async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(Constants.token) ?? "";

    if (!mounted) return;

    if (token.isNotEmpty) {
      Navigator.pushNamedAndRemoveUntil(context, "/dashboard", (route) => false);
    } else {
      Navigator.pushNamedAndRemoveUntil(context, "/on_boarding", (route) => false);
    }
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
