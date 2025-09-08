import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/extensions/snackbar_extension.dart';
import 'package:delgo/features/auth/widgets/w_input_text.dart';
import 'package:delgo/features/auth/widgets/w_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../../../../core/constants/constants.dart';
import '../bloc/auth_bloc.dart';

class EnterUserInfoPage extends StatefulWidget {
  final String phoneNumber;

  const EnterUserInfoPage({super.key, required this.phoneNumber});

  @override
  State<EnterUserInfoPage> createState() => _EnterUserInfoPageState();
}

class _EnterUserInfoPageState extends State<EnterUserInfoPage> {
  final TextEditingController firstName = TextEditingController();
  final TextEditingController secondName = TextEditingController();

  bool isPressed = false;

  @override
  void initState() {
    super.initState();
    firstName.addListener(_validator);
    secondName.addListener(_validator);
  }

  void _validator() {
    setState(() {
      isPressed =
          firstName.text.trim().length > 2 && secondName.text.trim().length > 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenColor,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushNamed(
              context,
              "/verify",
              arguments: widget.phoneNumber,
            );
            context.showSnackBarMessage(state.response.message);
            debugPrint("::::::::::::: AuthSuccess ga tushdi");
          } else if (state is AuthFailure) {
            context.showSnackBarMessage(state.error);
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: AnimationLimiter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 800),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: [
                    SizedBox(height: 32.0),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        "Orqaga",
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.0,
                          fontFamily: Constants.exo,
                        ),
                      ),
                    ),
                    SizedBox(height: 36.0),
                    Text(
                      "Ism va familiyangizni kiriting",
                      style: TextStyle(
                        color: AppColors.softBlack,
                        fontSize: 20.0,
                        fontFamily: Constants.exo,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16.0),
                    Text(
                      "DELGO yetkazib beruvchilari sizga murojat qilishi uchun ma'lumotlarni to'ldiring",
                      style: TextStyle(
                        color: AppColors.coolGray,
                        fontSize: 16.0,
                        fontFamily: Constants.exo,
                      ),
                    ),
                    SizedBox(height: 16.0),
                    WInputText(controller: firstName, hintText: "Ism"),
                    SizedBox(height: 16.0),
                    WInputText(controller: secondName, hintText: "Familya"),
                    SizedBox(height: 16.0),
                    WLoadingButton(
                      onPressed: () {
                        context.read<AuthBloc>().add(
                          RegisterEvent(
                            firstName.text,
                            secondName.text,
                            widget.phoneNumber,
                          ),
                        );
                      },
                      title: "Davom etish",
                      isPressed: isPressed,
                      isLoading: isLoading,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
