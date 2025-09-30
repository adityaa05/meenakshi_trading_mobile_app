import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';

class PrimaryBackgroundContainer extends StatelessWidget {
  final Widget? child;
  const PrimaryBackgroundContainer({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.6, 1],
          colors: [
            AppColors.scaffoldBackgroundColor,
            AppColors.primarySwatch.shade50,
          ],
        ),
      ),
      child: child,
    );
  }
}
