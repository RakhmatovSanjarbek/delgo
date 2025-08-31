
import 'package:flutter/material.dart';

class ToolbarOvalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, size.height); // pastdan boshlaymiz
    path.quadraticBezierTo(
      size.width / 2, size.height - 40, // yuqoriga ko‘tarilgan
      size.width, size.height,
    );
    path.lineTo(size.width, 0);
    path.lineTo(0, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class TopArcClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {

    final controlHeight = size.height * 0.3; // 30% yuqoriga ko'taramiz (dynamic)

    Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(0, size.height);

    // Dinamik boshqaruvchi nuqta
    path.quadraticBezierTo(
      size.width / 2, size.height - controlHeight,
      size.width, size.height,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

