import 'package:delgo/core/colors/app_colors.dart';
import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/core/extensions/snackbar_extension.dart';
import 'package:delgo/features/auth/bloc/auth_bloc.dart';
import 'package:delgo/features/auth/widgets/w_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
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
      backgroundColor: AppColors.nearlyWhite,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushNamed(context, "/verify", arguments: sendApi(controller.text));
            context.showSnackBarMessage(state.response.message);
          } else if (state is AuthNeedRegister) {
            Navigator.pushNamed(
              context,
              "/register",
              arguments: sendApi(controller.text),
            );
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
                    SizedBox(height: 56.0),
                    Text(
                      "Telefon raqamingizni kiriting",
                      style: TextStyle(
                        color: AppColors.softBlack,
                        fontSize: 20.0,
                        fontFamily: Constants.exo,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16.0),
                    Text(
                      "DELGO xizmatlaridan foydalanish uchun raqamingizni tasdiqlang",
                      style: TextStyle(
                        color: AppColors.coolGray,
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
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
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
                                hint: Text(
                                  "Telefon raqam",
                                  style: TextStyle(
                                    color: AppColors.coolGray,
                                    fontSize: 16.0,
                                    fontFamily: Constants.exo,
                                  ),
                                ),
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
                      onPressed: () {
                        context.read<AuthBloc>().add(
                          LoginEvent(sendApi(controller.text)),
                        );
                      },
                      isPressed: isPressed,
                      isLoading: isLoading,
                      title: "Davom eting",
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

  String sendApi(String input) {
    return input.replaceAll(RegExp(r'[^0-9]'), '');
  }
}
