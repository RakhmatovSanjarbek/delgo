import 'package:flutter/material.dart';

class AuthService {
  static final GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();

  static void redirectToLogin() {
    final ctx = navigatorKey.currentContext;
    if (ctx != null) {
      Navigator.pushNamedAndRemoveUntil(
        ctx,
        "/login",
            (route) => false,
      );
    }
  }
}