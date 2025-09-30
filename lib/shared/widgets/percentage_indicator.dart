import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CurvedLinearProgressIndicator extends StatefulWidget {
  final double progress;
  final num? exceededPercentage;

  const CurvedLinearProgressIndicator({
    super.key,
    required this.progress,
    this.exceededPercentage,
  });

  @override
  State<CurvedLinearProgressIndicator> createState() =>
      _CurvedLinearProgressIndicatorState();
}

class _CurvedLinearProgressIndicatorState
    extends State<CurvedLinearProgressIndicator> {
  double animatedProgress = 0.0;

  @override
  void initState() {
    super.initState();
    animatedProgress = widget.progress;
  }

  @override
  void didUpdateWidget(CurvedLinearProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.progress != animatedProgress) {
      setState(() {
        animatedProgress = widget.progress;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            alignment: Alignment(animatedProgress * 2 - 1, 1),
            padding: const EdgeInsets.only(right: 8.0),
            child: Text(
              (widget.exceededPercentage != null &&
                      widget.exceededPercentage! > 100)
                  ? "${widget.exceededPercentage}%"
                  : '${(animatedProgress * 100).toStringAsFixed(0)}%',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        if (animatedProgress <= 0.9)
          Positioned(
            right: 0,
            top: 20,
            child: Text(
              '100%',
              style: AppTextStyles.h6.copyWith(
                color: context.getAdaptiveLightGrey(),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.only(top: 8.0, left: 4, right: 4),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.0),
            child: LinearProgressIndicator(
              backgroundColor: AppColors.grey300,
              value: animatedProgress,
              minHeight: 8,
              color: context.primaryColor(),
            ),
          ),
        ),
      ],
    );
  }
}
