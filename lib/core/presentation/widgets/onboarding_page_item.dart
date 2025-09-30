import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_local_image_view.dart';
import 'package:flutter/material.dart';

import '../../../shared/theme/app_text_styles.dart';
import '../models/onboarding_model.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingModel onboardingData;
  const OnboardingPageItem({super.key, required this.onboardingData});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          (context.height() * .1).hGap(),
          CustomLocalImageView(
            assetName: onboardingData.image,
            width: context.isTablet()
                ? context.width() * .5
                : context.width() * .85,
            height: context.isTablet()
                ? context.width() * .25
                : context.height() * .40,
            fit: BoxFit.contain,
          ),
          32.hGap(),
          Text(
            onboardingData.heading,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          16.hGap(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              onboardingData.body,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.secondaryTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
