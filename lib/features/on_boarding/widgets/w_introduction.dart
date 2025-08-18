import 'package:delgo/core/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class WIntroduction extends StatefulWidget {
  final String? imageUrl;
  final String? lottieUrl;
  final double? lottieWidth;
  final double? lottieHeight;
  final String title;
  final String subTitle;
  final double? imageWidth;
  final double? imageHeight;
  final TextStyle titleTextStyle;
  final TextStyle subTitleTextStyle;

  const WIntroduction({
    super.key,
    this.imageUrl,
    this.lottieUrl,
    required this.title,
    required this.subTitle,
    this.titleTextStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      fontFamily: Constants.exo,
    ),
    this.subTitleTextStyle = const TextStyle(
      fontSize: 14,
      fontFamily: Constants.exo,
    ),
    this.imageWidth = 360,
    this.imageHeight = 360,
    this.lottieHeight = 360,
    this.lottieWidth = 360,
  });

  @override
  State<StatefulWidget> createState() {
    return WIntroductionState();
  }
}

class WIntroductionState extends State<WIntroduction> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 80),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Center(
            child: widget.lottieUrl != null
                ? Lottie.asset(
                    widget.lottieUrl!,
                    height: widget.lottieHeight,
                    width: widget.lottieWidth,
                  )
                : widget.imageUrl != null
                ? Image.asset(
                    widget.imageUrl!,
                    height: widget.imageHeight,
                    width: widget.imageWidth,
                  )
                : SizedBox(),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                textAlign: TextAlign.start,
                overflow: TextOverflow.clip,
                style: widget.titleTextStyle,
              ),
              SizedBox(height: 10.0),
              Text(
                widget.subTitle,
                style: widget.subTitleTextStyle,
                overflow: TextOverflow.clip,
                textAlign: TextAlign.start,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
