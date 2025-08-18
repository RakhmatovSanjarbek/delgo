import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/features/auth/sign_up/pages/enter_user_info_page.dart';
import 'package:delgo/features/auth/widgets/w_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EnterPhonePage extends StatefulWidget {
  const EnterPhonePage({super.key});

  @override
  State<EnterPhonePage> createState() => _EnterPhonePageState();
}

class _EnterPhonePageState extends State<EnterPhonePage> {
  final TextEditingController controller = TextEditingController();

  bool isPressed = false;

  @override
  void initState() {
    controller.addListener(_validator);
    super.initState();
  }

  void _validator() {
    final pattern = RegExp(r'^\(\d{2}\) \d{3}-\d{2}-\d{2}$');

    if (pattern.hasMatch(controller.text)) {
      setState(() {
        isPressed = true;
      });
    } else {
      setState(() {
        isPressed = false;
      });
    }
  }

  final _mask = MaskTextInputFormatter(
    mask: '(##) ###-##-##',
    filter: {'#': RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.eager,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenColor,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 56.0),
            Text(
              "Telefon raqamingizni kiriting",
              style: TextStyle(
                color: AppColors.blackColor,
                fontSize: 20.0,
                fontFamily: Constants.exo,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.0),
            Text(
              "DELGO xizmatlaridan foydalanish uchun raqamingizni tasdiqlang",
              style: TextStyle(
                color: AppColors.blackColor,
                fontSize: 16.0,
                fontFamily: Constants.exo,
              ),
            ),
            SizedBox(height: 16.0),
            Container(
              width: double.infinity,
              height: 56.0,
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Row(
                children: [
                  Text(
                    "+998  |",
                    style: TextStyle(
                      color: AppColors.blackColor,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      fontFamily: Constants.exo,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [_mask],
                      decoration: InputDecoration(
                        hintText: "Telefon raqam",
                        border: InputBorder.none,
                      ),
                      style: TextStyle(
                        color: AppColors.blackColor,
                        fontSize: 16.0,
                        fontFamily: Constants.exo,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.0),
            WLoadingButton(
              onPressed: () => nextPage(context, formatPhone(controller.text)),
              isPressed: isPressed,
              title: "Davom eting",
            ),
          ],
        ),
      ),
    );
  }

  void nextPage(BuildContext context, String phoneNumber) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EnterUserInfoPage(phoneNumber: phoneNumber),
      ),
    );
  }

  String formatPhone(String input) {
    final digits = input.replaceAll(RegExp(r'[^0-9]'), '');
    return '+998$digits';
  }
}
