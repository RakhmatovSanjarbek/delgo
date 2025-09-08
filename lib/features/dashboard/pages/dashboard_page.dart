import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/core/svg/app_svg.dart';
import 'package:delgo/features/home/page/home_page.dart';
import 'package:delgo/features/home/page/home_page.dart';
import 'package:delgo/features/profile/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    HomePage(),
    const Center(child: Text("Shopping")),
    const Center(child: Text("List")),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenColor,
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.whiteColor,
        selectedItemColor: AppColors.mainColor,
        unselectedItemColor: AppColors.coolGray,
        selectedLabelStyle: TextStyle(
          color: AppColors.mainColor,
          fontFamily: Constants.exo,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          color: AppColors.darkGray,
          fontFamily: Constants.exo,
          fontWeight: FontWeight.bold,
        ),
        showUnselectedLabels: true,
        showSelectedLabels: true,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppSvg.icHomeNoSelect,
              colorFilter: ColorFilter.mode(
                AppColors.darkGray,
                BlendMode.srcIn,
              ),
            ),
            activeIcon: SvgPicture.asset(
              AppSvg.icHomeSelect,
              colorFilter: ColorFilter.mode(
                AppColors.mainColor,
                BlendMode.srcIn,
              ),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppSvg.icShoppingNoSelect,
              colorFilter: ColorFilter.mode(
                AppColors.darkGray,
                BlendMode.srcIn,
              ),
            ),
            activeIcon: SvgPicture.asset(
              AppSvg.icShoppingSelect,
              colorFilter: ColorFilter.mode(
                AppColors.mainColor,
                BlendMode.srcIn,
              ),
            ),
            label: "Basket",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppSvg.icListNoSelect,
              colorFilter: ColorFilter.mode(
                AppColors.darkGray,
                BlendMode.srcIn,
              ),
            ),
            activeIcon: SvgPicture.asset(
              AppSvg.icListSelect,
              colorFilter: ColorFilter.mode(
                AppColors.mainColor,
                BlendMode.srcIn,
              ),
            ),
            label: "List",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppSvg.icProfileNoSelect,
              colorFilter: ColorFilter.mode(
                AppColors.darkGray,
                BlendMode.srcIn,
              ),
            ),
            activeIcon: SvgPicture.asset(
              AppSvg.icProfileSelect,
              colorFilter: ColorFilter.mode(
                AppColors.mainColor,
                BlendMode.srcIn,
              ),
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
