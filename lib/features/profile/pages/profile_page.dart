import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/core/extensions/snackbar_extension.dart';
import 'package:delgo/core/svg/app_svg.dart';
import 'package:delgo/features/dialog/custom_alert_dialog.dart';
import 'package:delgo/features/profile/widgets/w_action_button.dart';
import 'package:delgo/features/profile/widgets/w_select_language.dart';
import 'package:delgo/features/profile/widgets/w_select_theme.dart';
import 'package:delgo/features/profile/widgets/w_user_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  void _showLogOutDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => CustomAlertDialog(
        title: "Ilovadan chiqish",
        content: "Rostdan ham ilovadan chiqmoqchimisiz",
        onConfirm: () {
          context.showSnackBarMessage("Hisobdan chiqildi");
        },
        cancelTitle: "Yo'q",
        confirmTitle: "Ha",
      ),
    );
  }

  void _selectLanguage(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      context: context,
      builder: (context) {
        return Wrap(children: [WSelectLanguage()]);
      },
    );
  }

  void _selectTheme(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      context: context,
      builder: (context) {
        return Wrap(children: [WSelectTheme()]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: AnimationLimiter(
          child: ListView(
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 500),
              childAnimationBuilder: (widget) => SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(child: widget),
              ),
              children: [
                const SizedBox(height: 24.0),
                WUserInfo(
                  imageUrl:
                      "https://img.freepik.com/free-photo/portrait-white-man-isolated_53876-40306.jpg?semt=ais_hybrid&w=740&q=80",
                  firstName: "Sanjarbek",
                  secondName: "Rahmatov",
                  phoneNumber: "+998944856603",
                ),
                const SizedBox(height: 16),
                const SizedBox(height: 24.0),
                WActionButton(
                  svgIcon: AppSvg.icEdit,
                  title: "Tahrirlash",
                  onPressed: () {},
                ),
                const SizedBox(height: 8.0),
                WActionButton(
                  svgIcon: AppSvg.icListNoSelect,
                  title: "Buyurtmalar ro'yxati",
                  onPressed: () {},
                ),
                const SizedBox(height: 8.0),
                WActionButton(
                  svgIcon: AppSvg.icPromoCode,
                  title: "Promokodlar",
                  onPressed: () {},
                ),
                const SizedBox(height: 8.0),
                WActionButton(
                  svgIcon: AppSvg.icMessage,
                  title: "Yordam",
                  onPressed: () {},
                ),
                const SizedBox(height: 8.0),
                WActionButton(
                  svgIcon: AppSvg.icTranslate,
                  title: "Til",
                  onPressed: () => _selectLanguage(context),
                ),
                const SizedBox(height: 8.0),
                WActionButton(
                  svgIcon: AppSvg.icNight,
                  title: "Mavzu",
                  onPressed: () => _selectTheme(context),
                ),
                const SizedBox(height: 8.0),
                WActionButton(
                  svgIcon: AppSvg.icPolitics,
                  title: "Maxfiylik siyosati",
                  onPressed: () {},
                ),
                const SizedBox(height: 8.0),
                WActionButton(
                  svgIcon: AppSvg.icContract,
                  title: "Foydalanuvchi shartnomasi",
                  onPressed: () {},
                ),
                const SizedBox(height: 8.0),
                WActionButton(
                  svgIcon: AppSvg.icInfo,
                  title: "Ilova haqida (versiya 0.0.1)",
                  onPressed: () {
                  },
                ),
                const SizedBox(height: 8.0),
                WActionButton(
                  svgIcon: AppSvg.icLogout,
                  title: "Chiqish",
                  onPressed: () => _showLogOutDialog(context),
                  iconColor: AppColors.redColor,
                  titleColor: AppColors.redColor,
                ),
                const SizedBox(height: 16.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(Constants.token);
  }
}
