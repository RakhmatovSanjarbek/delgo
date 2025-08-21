import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/svg/app_svg.dart';

class WUserInfo extends StatelessWidget {
  final String imageUrl;
  final String firstName;
  final String secondName;
  final String phoneNumber;

  const WUserInfo({
    super.key,
    required this.imageUrl,
    required this.firstName,
    required this.secondName,
    required this.phoneNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: Stack(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(40.0),
                  child: Image.network(imageUrl, fit: BoxFit.cover),
                ),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  width: 30.0,
                  height: 30.0,
                  decoration: BoxDecoration(
                    color: AppColors.mainColor,
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(
                    AppSvg.icEdit,
                    colorFilter: ColorFilter.mode(
                      AppColors.whiteColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.0,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$firstName $secondName",
              style: TextStyle(
                color: AppColors.mainColor,
                fontWeight: FontWeight.w900,
                fontSize: 18.0,
              ),
            ),
            Text(
              phoneNumber,
              style: TextStyle(
                  color: AppColors.mainColor,
                  fontSize: 14.0
              ),
            ),
          ],
        ),
      ],
    );
  }
}
