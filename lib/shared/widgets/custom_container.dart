import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../theme/app_colors.dart';
import 'ripple_widget.dart';

class CustomContainer extends StatelessWidget {
  final double radius;
  final String text;
  final VoidCallback? onClick;
  final Widget? trailing;
  final double? width;
  final double? height;
  final Color? textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final double verticalPadding;
  final double horizontalPadding;
  final Widget? child;
  final TextAlign textAlign;
  final List<BoxShadow>? boxShadows;
  final EdgeInsetsGeometry? margin;
  final bool hasBorder;
  final double borderWidth;
  final Color borderColor;
  final Color rippleColor;
  final Color? color;
  const CustomContainer({
    super.key,
    this.radius = 12.0,
    this.text = "",
    this.trailing,
    this.textColor,
    this.fontSize = 16.0,
    this.fontWeight = FontWeight.normal,
    this.height,
    this.verticalPadding = 12.0,
    this.horizontalPadding = 12.0,
    this.textAlign = TextAlign.start,
    this.width,
    this.onClick,
    this.boxShadows,
    this.margin,
    this.child,
    this.hasBorder = false,
    this.borderWidth = 1.0,
    this.borderColor = Colors.grey,
    this.rippleColor = AppColors.grey300,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = (color != null)
        ? color
        : context.isDarkMode()
        ? AppColors.grey800
        : AppColors.white;
    return Material(
      borderRadius: BorderRadius.circular(radius),
      color: Colors.transparent,
      child: Container(
        width: width,
        height: height,
        margin: margin,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: hasBorder
              ? Border.all(width: borderWidth, color: borderColor)
              : null,
          color: bgColor,
          boxShadow:
              boxShadows ??
              [
                BoxShadow(
                  color: context.isDarkMode()
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.black.withValues(alpha: 0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
        ),
        child: Ripple(
          rippleRadius: radius,
          rippleSplashColor: rippleColor,
          onTap: onClick,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            child:
                child ??
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        text,
                        textAlign: textAlign,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: fontSize,
                          color: textColor,
                        ),
                      ),
                    ),
                    trailing ?? const SizedBox(),
                  ],
                ),
          ),
        ),
      ),
    );
  }
}
