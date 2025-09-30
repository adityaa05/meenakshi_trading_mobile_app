import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

class SlideDots extends StatelessWidget {
  final bool isActive;
  final Color? activeColor;
  final double? height;
  final double? width;

  const SlideDots({
    super.key,
    this.isActive = false,
    this.activeColor,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: height ?? 8.0,
      width: width ?? 8.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: isActive
            ? activeColor ?? context.primaryColor()
            : Colors.grey.shade300,
      ),
    );
  }
}
