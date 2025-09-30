import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/anim/scale_animation_widget.dart';
import '../widgets/custom_container.dart';

class CommonDialogs {
  CommonDialogs._();

  static Future<bool?> showConfirmationDialog(
    BuildContext context, {
    required String title,
    String? content,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
    bool isCancellable = true,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    Color? confirmBtnColor,
  }) async {
    return await showCustomDialog<bool>(
      context,
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: AppTextStyles.bodyLarge.copyWith(
              color: context.primaryTextColor(),
            ),
            textAlign: TextAlign.center,
          ),
          if (content != null) ...[
            const SizedBox(height: 16),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomContainer(
                  onClick: () {
                    Navigator.of(context).pop(false);
                    onCancel?.call();
                  },
                  horizontalPadding: 12,
                  verticalPadding: 8,
                  boxShadows: const [],
                  color: AppColors.grey400,
                  child: Text(
                    cancelText,
                    style: AppTextStyles.labelLarge.copyWith(
                      fontSize: 15,
                      color: AppColors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomContainer(
                  onClick: () {
                    Navigator.of(context).pop(true);
                    onConfirm?.call();
                  },
                  horizontalPadding: 12,
                  verticalPadding: 8,
                  boxShadows: const [],
                  color: confirmBtnColor ?? context.primaryColor(),
                  child: Text(
                    confirmText,
                    style: AppTextStyles.labelLarge.copyWith(
                      fontSize: 15,
                      color: AppColors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      isCancellable: isCancellable,
    );
  }

  static Future<T?> showCustomDialog<T>(
    BuildContext context,
    Widget child, {
    bool isCancellable = true,
  }) async {
    return await showDialog<T>(
      barrierDismissible: isCancellable,
      context: context,
      builder: (context) {
        return PopScope(
          canPop: isCancellable,
          child: ScaleAnimationWidget(
            duration: const Duration(milliseconds: 500),
            child: AlertDialog(
              backgroundColor: context.isDarkMode()
                  ? AppColors.colorPrimary
                  : AppColors.white,
              content: child,
            ),
          ),
        );
      },
    );
  }
}
