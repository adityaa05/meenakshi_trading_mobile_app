import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

///With the use of this widget you can apply ripple effect to any type of widget also making it clickable
///
///Make sure this widget is a top level widget for the intended clickable child widget
class Ripple extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget? child;
  final Color? rippleSplashColor;
  final double rippleRadius;
  final String? tooltip;

  const Ripple({
    super.key,
    this.child,
    this.onTap,
    this.rippleSplashColor = AppColors.grey300,
    this.rippleRadius = 8,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Tooltip(
        message: tooltip ?? "",
        child: InkWell(
          splashColor: rippleSplashColor,
          highlightColor: Colors.transparent,
          borderRadius: BorderRadius.circular(rippleRadius),
          onTap: onTap,
          child: child,
        ),
      ),
    );
  }
}
