import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class PrimaryButton extends StatefulWidget {
  final String? btnText;
  final double? width;
  final double height;
  final Function()? onPressed;
  final Color? colorLight;
  final Color? colorDark;
  final Color? textColorLight;
  final Color? textColorDark;
  final double textSize;
  final Widget? child;
  final bool isLoading;
  final bool loaderWithText;
  final String loadingText;
  final double textHorizontalPadding;
  final double textVerticalPadding;
  final bool isEnabled;
  final double radius;
  final double elevation;

  const PrimaryButton({
    super.key,
    this.btnText,
    this.width,
    this.height = 45.0,
    this.onPressed,
    this.colorLight,
    this.colorDark,
    this.textColorDark,
    this.textColorLight,
    this.child,
    this.isLoading = false,
    this.isEnabled = true,
    this.textSize = 16.0,
    this.loaderWithText = false,
    this.loadingText = "Please wait...",
    this.textVerticalPadding = 0,
    this.textHorizontalPadding = 0,
    this.radius = 8,
    this.elevation = 0.0,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool isEnabled = true;
  @override
  Widget build(BuildContext context) {
    final canClick = widget.isLoading
        ? false
        : (widget.onPressed != null && widget.isEnabled);
    final isLightMode = Theme.of(context).brightness == Brightness.light;

    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: ElevatedButton(
        style: isLightMode
            ? AppTheme.buttonStyle.copyWith(
                elevation: WidgetStatePropertyAll(widget.elevation),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(widget.radius),
                  ),
                ),
                backgroundColor: WidgetStatePropertyAll(
                  canClick
                      ? widget.colorLight ?? AppColors.colorPrimary
                      : AppColors.grey400,
                ),
              )
            : AppTheme.buttonStyle.copyWith(
                elevation: WidgetStatePropertyAll(widget.elevation),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(widget.radius),
                  ),
                ),
                backgroundColor: WidgetStatePropertyAll(
                  canClick
                      ? widget.colorDark ?? AppColors.primarySwatch.shade700
                      : AppColors.grey400,
                ),
              ),
        onPressed: canClick
            ? () {
                //Preventing double from simultaneous clicks (Debouncing)
                if (isEnabled) {
                  if (!widget.isLoading) {
                    widget.onPressed?.call();
                    setState(() {
                      isEnabled = false;
                      Future.delayed(const Duration(milliseconds: 500)).then((
                        value,
                      ) {
                        if (mounted) {
                          setState(() {
                            isEnabled = true;
                          });
                        }
                      });
                    });
                  }
                }
              }
            : null,
        child: (widget.child != null && !widget.isLoading)
            ? widget.child
            : Align(
                alignment: Alignment.center,
                child: widget.isLoading
                    ? widget.loaderWithText
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: widget.height / 2,
                                  height: widget.height / 2,
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.white,
                                  ),
                                ),
                                const SizedBox(width: 8.0),
                                Text(
                                  widget.loadingText,
                                  style: AppTextStyles.labelLarge.copyWith(
                                    color: AppColors.white,
                                  ),
                                ),
                              ],
                            )
                          : SizedBox(
                              width: widget.height / 2,
                              height: widget.height / 2,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.white,
                              ),
                            )
                    : Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: widget.textHorizontalPadding,
                          vertical: widget.textVerticalPadding,
                        ),
                        child: Text(
                          widget.btnText ?? "",
                          style: AppTextStyles.labelLarge.copyWith(
                            fontSize: widget.textSize,
                            color: isLightMode
                                ? widget.textColorLight ?? AppColors.white
                                : widget.textColorDark ?? AppColors.white,
                          ),
                        ),
                      ),
              ),
      ),
    );
  }
}
