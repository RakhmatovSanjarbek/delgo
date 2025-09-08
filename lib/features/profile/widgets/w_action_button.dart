import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/colors/app_colors.dart';

class WActionButton extends StatefulWidget {
  final String svgIcon;
  final String title;
  final Color iconColor;
  final Color titleColor;
  final Color defaultColor;
  final Color pressedColor;
  final VoidCallback onPressed;

  const WActionButton({
    super.key,
    required this.svgIcon,
    required this.title,
    this.iconColor = AppColors.mainColor,
    this.titleColor = AppColors.mainColor,
    this.defaultColor = Colors.white,
    this.pressedColor = const Color(0xFFE0E0E0),
    required this.onPressed,
  });

  @override
  State<WActionButton> createState() => _WActionButtonState();
}

class _WActionButtonState extends State<WActionButton> {
  bool _isPressed = false;

  void _handleTap() {
    setState(() => _isPressed = true);
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) {
        setState(() => _isPressed = false);
      }
    });
    widget.onPressed();
    debugPrint("Button bosildi: ${widget.title}");
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: _handleTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          height: 64.0,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.0),
            color: _isPressed ? widget.pressedColor : widget.defaultColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                widget.svgIcon,
                colorFilter: ColorFilter.mode(
                  widget.iconColor,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 12.0),
              Text(
                widget.title,
                style: TextStyle(
                  color: widget.titleColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
