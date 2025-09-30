import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/theme/app_assets.dart';
import 'package:meenakshitrading/shared/theme/app_constants.dart';
import 'package:meenakshitrading/shared/widgets/custom_local_image_view.dart';

import '../theme/app_colors.dart';
import 'primary_button.dart';

class EmptyView extends StatelessWidget {
  final String? message;
  final VoidCallback? onReload;
  const EmptyView({super.key, this.message, this.onReload});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomLocalImageView(
            assetName: AppAssets.noData,
            width: 150,
            height: 150,
          ),
          const SizedBox(height: 16.0),
          Text(
            message ?? AppConstants.noDataText,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: AppColors.commonValueColor,
            ),
          ),
          const SizedBox(height: 16),
          if (onReload != null)
            PrimaryButton(
              onPressed: onReload,
              height: 35,
              width: 100,
              btnText: "Retry",
            ),
        ],
      ),
    );
  }
}
