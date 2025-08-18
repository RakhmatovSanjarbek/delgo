import 'package:delgo/features/on_boarding/widgets/w_introduction.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie_screen_onboarding_flutter/circle_progress_bar.dart';

class WOnBoarding extends StatefulWidget {
  final List<WIntroduction>? introductionList;
  final Color? backgroudColor;
  final Color? foregroundColor;
  final TextStyle? skipTextStyle;
  final Function()? onTapSkipButton;

  const WOnBoarding({
    super.key,
    this.introductionList,
    this.onTapSkipButton,
    this.backgroudColor,
    this.foregroundColor,
    this.skipTextStyle = const TextStyle(fontSize: 20),
  });

  @override
  _WOnBoardingState createState() => _WOnBoardingState();
}

class _WOnBoardingState extends State<WOnBoarding> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;
  double progressPercent = 0;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Stack(
          children: [
            Container(
              color: widget.backgroudColor ??
                  Theme.of(context).colorScheme.surface,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 550.0,
                        child: PageView(
                          physics: ClampingScrollPhysics(),
                          controller: _pageController,
                          onPageChanged: (int page) {
                            setState(() {
                              _currentPage = page;
                            });
                          },
                          children: widget.introductionList!,
                        ),
                      ),
                    ),
                    _customProgress(),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 24.0,
              right: 0,
              child: TextButton(
                onPressed: widget.onTapSkipButton,
                child: Text("O'tkazib yuborish", style: widget.skipTextStyle),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _customProgress() {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: CircleProgressBar(
            backgroundColor: Colors.white,
            foregroundColor:
            widget.foregroundColor ?? Theme.of(context).primaryColor,
            value: ((_currentPage + 1) * 1.0 / widget.introductionList!.length),
          ),
        ),
        Container(
          height: 55,
          width: 55,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: (widget.foregroundColor ?? Theme.of(context).primaryColor)
                .withOpacity(0.5),
          ),
          child: IconButton(
            onPressed: () {
              _currentPage != widget.introductionList!.length - 1
                  ? _pageController.nextPage(
                duration: Duration(milliseconds: 500),
                curve: Curves.ease,
              )
                  : widget.onTapSkipButton!();
            },
            icon: Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
            ),
            iconSize: 15,
          ),
        )
      ],
    );
  }
}