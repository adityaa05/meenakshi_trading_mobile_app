import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/core/domain/providers/product_providers.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/shrink_widget.dart';

import '../theme/app_assets.dart';
import '../theme/app_colors.dart';
import 'custom_local_image_view.dart';

class CustomAppBar extends StatelessWidget {
  final String? title;
  final List<Widget>? actionsList;
  final VoidCallback? onBackPressed;
  final Widget? leading;
  const CustomAppBar({
    super.key,
    this.leading,
    this.title,
    this.actionsList,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.appBarImg),
          fit: BoxFit.cover,
        ),
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: context.isDarkMode()
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      height: kToolbarHeight,
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: _buildContent(),
    );
  }

  _buildContent() {
    if (title != null) {
      return Row(
        children: [
          if (onBackPressed != null)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ShrinkWidget(
                onPressed: onBackPressed,
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: AppColors.colorPrimary,
                ),
              ),
            ),
          Expanded(
            child: Text(
              title!,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.colorPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (actionsList == null) _buildCartIcon() else ...actionsList!,
        ],
      );
    }
    return Row(
      children: [
        const Spacer(),
        CustomLocalImageView(
          assetName: AppAssets.appLogo,
          width: null,
          height: 48,
        ),
        const Spacer(),
        if (actionsList == null) _buildCartIcon() else ...actionsList!,
      ],
    );
    //Center logo with action list
    // return SizedBox(
    //   width: double.infinity,
    //   child: Stack(
    //     children: [
    //       Center(
    //         child: CustomLocalImageView(
    //           assetName: AppAssets.appLogo,
    //           width: null,
    //           height: 48,
    //         ),
    //       ),
    //       Positioned(
    //         right: 0,
    //         top: 0,
    //         bottom: 0,
    //         child: Row(
    //           mainAxisSize: MainAxisSize.min,
    //           children: [
    //             if (actionsList == null) _buildCartIcon() else ...actionsList!,
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }

  _buildCartIcon() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final cartCount = ref.watch(cartProvider).items.length;
        return ShrinkWidget(
          onPressed: () {
            ref.read(dashboardProvider).setPage(2);
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              CustomLocalImageView(assetName: AppAssets.cartIcon),
              if (cartCount != 0)
                Positioned(right: -5, child: Badge.count(count: cartCount)),
            ],
          ),
        );
      },
    );
  }
}
