import 'dart:async';

import 'package:delgo/features/auth/widgets/w_loading_button.dart';
import 'package:delgo/features/dashboard/pages/dashboard_page.dart';
import 'package:delgo/features/home/page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/constants/constants.dart';

class ConfirmCodePage extends StatefulWidget {
  final String phoneNumber;
  final String firstName;
  final String secondName;

  const ConfirmCodePage({
    super.key,
    required this.phoneNumber,
    required this.firstName,
    required this.secondName,
  });

  @override
  State<ConfirmCodePage> createState() => _ConfirmCodePageState();
}

class _ConfirmCodePageState extends State<ConfirmCodePage> {
  List<TextEditingController> _controllers = [];
  List<FocusNode> _focusNodes = [];

  Timer? _timer;
  int _remainingSeconds = 60;
  String _timeText = '01:00';

  bool isPressed = false;

  @override
  void initState() {
    super.initState();
    startTimer();
    _controllers = List.generate(4, (_) => TextEditingController());
    _focusNodes = List.generate(4, (_) => FocusNode());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });
  }

  void startTimer() {
    _timer?.cancel();
    _remainingSeconds = 60;
    _updateTimeText();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _remainingSeconds--;
        _updateTimeText();
        if (_remainingSeconds <= 0) {
          _timer?.cancel();
        }
      });
    });
  }

  void _updateTimeText() {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    _timeText = '$minutes:$seconds';
  }

  void checkAllFilled() {
    final allFilled = _controllers.every((c) => c.text.length == 1);
    setState(() {
      isPressed = allFilled;
    });
  }

  Widget buildOtpFields() {
    final widgets = List.generate(4, (index) {
      return SizedBox(
        width: 50,
        height: 50,
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: TextStyle(
            color: AppColors.blackColor,
            fontSize: 14,
            fontFamily: Constants.exo,
            fontWeight: FontWeight.bold,
          ),
          decoration: InputDecoration(
            counterText: '',
            hintText: '-',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.greyColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: AppColors.mainColor,
                width: 2,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.greyColor),
            ),
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              if (index < 3) {
                FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
              } else {
                FocusScope.of(context).unfocus();
              }
            } else {
              if (index > 0) {
                FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
              }
            }
            checkAllFilled();
          },
        ),
      );
    });

    return AnimationLimiter(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(widgets.length, (index) {
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 1000),
            child: SlideAnimation(
              horizontalOffset: index.isEven ? 50.0 : -50.0,
              child: FadeInAnimation(child: widgets[index]),
            ),
          );
        }),
      ),
    );
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenColor,
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: AnimationLimiter(
          child: Column(
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 800),
              childAnimationBuilder: (widget) => SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(child: widget),
              ),
              children: [
                SizedBox(height: 24.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                      "Tasdiqlash kodini kiriting",
                      style: TextStyle(
                        color: AppColors.softBlack,
                        fontSize: 20.0,
                        fontFamily: Constants.exo,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16.0),
                    Text(
                      "${widget.phoneNumber} raqamiga yuborilgan 4 xonali tasdiqlash kodini kiriting",
                      style: TextStyle(
                        color: AppColors.coolGray,
                        fontSize: 16.0,
                        fontFamily: Constants.exo,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.0),
                buildOtpFields(),
                SizedBox(height: 16.0),
                TextButton(
                  onPressed: _timeText == "00:00"
                      ? () {
                          startTimer();
                          clearOtpFields();
                        }
                      : null,
                  child: _timeText == "00:00"
                      ? const Text(
                          "Kodni qayta olish uchun bosing",
                          style: TextStyle(
                            color: AppColors.mainColor,
                            fontFamily: Constants.exo,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : Text(
                          "Kodni qayta olish $_timeText",
                          style: const TextStyle(
                            color: AppColors.greyColor,
                            fontFamily: Constants.exo,
                          ),
                        ),
                ),
                SizedBox(height: 16.0),
                WLoadingButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => DashboardPage()),
                    );
                  },
                  title: "Tasdiqlash",
                  isPressed: isPressed,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void clearOtpFields() {
    for (var controller in _controllers) {
      controller.clear();
    }
    FocusScope.of(context).requestFocus(_focusNodes[0]);
  }
}
