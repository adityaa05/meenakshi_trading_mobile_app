import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'shrink_widget.dart';

class ShrinkPrimaryButton extends StatefulWidget {
  final String? btnText;
  final double? width;
  final double height;
  final Function()? onPressed;
  final Color? color;
  final bool hasBorder;
  final Color textColor;
  final double textSize;
  final Widget? child;
  final bool isLoading;
  final double cornerRadius;
  final double elevation;
  final double borderWidth;
  final Color borderColor;
  final FontWeight fontWeight;
  final bool loaderWithText;
  final String loadingText;
  final Color gradientColorOne;
  final Color gradientColorTwo;
  final AlignmentGeometry gradientBegin;
  final AlignmentGeometry gradientEnd;
  final double textHorizontalPadding;
  final double textVerticalPadding;
  final double horizontalPadding;
  final double verticalPadding;
  final bool isEnabled;
  final Color? rippleColor;

  const ShrinkPrimaryButton({
    super.key,
    this.btnText,
    this.width,
    this.height = 45.0,
    this.onPressed,
    this.color,
    this.child,
    this.isLoading = false,
    this.hasBorder = false,
    this.isEnabled = true,
    this.textColor = AppColors.white,
    this.textSize = 15.0,
    this.cornerRadius = 12.0,
    this.elevation = 1.0,
    this.borderColor = AppColors.grey400,
    this.borderWidth = 1.0,
    this.fontWeight = FontWeight.w500,
    this.loaderWithText = false,
    this.loadingText = "Please wait...",
    this.textVerticalPadding = 0,
    this.textHorizontalPadding = 0,
    this.gradientColorOne = AppColors.colorPrimary,
    this.gradientColorTwo = AppColors.colorPrimary,
    this.gradientBegin = Alignment.topCenter,
    this.gradientEnd = Alignment.bottomCenter,
    this.horizontalPadding = 0.0,
    this.verticalPadding = 0.0,
    this.rippleColor,
  });

  @override
  State<ShrinkPrimaryButton> createState() => _ShrinkPrimaryButtonState();
}

class _ShrinkPrimaryButtonState extends State<ShrinkPrimaryButton> {
  bool isEnabled = true;
  @override
  Widget build(BuildContext context) {
    final canClick = widget.isLoading
        ? false
        : (widget.onPressed != null && widget.isEnabled);
    return ShrinkWidget(
      cornerRadius: widget.cornerRadius,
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
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: widget.horizontalPadding,
          vertical: widget.verticalPadding,
        ),
        child: SizedBox(
          height: widget.height,
          width: widget.width,
          child: Container(
            decoration: BoxDecoration(
              border: widget.hasBorder
                  ? Border.all(
                      width: widget.borderWidth,
                      color: widget.borderColor,
                    )
                  : const Border(),
              borderRadius: BorderRadius.circular(widget.cornerRadius),
              gradient: LinearGradient(
                colors: (widget.isLoading || !widget.isEnabled)
                    ? [Colors.grey.shade300, Colors.grey.shade300]
                    : (widget.color != null)
                    ? [widget.color!, widget.color!]
                    : [widget.gradientColorOne, widget.gradientColorTwo],
                begin: widget.gradientBegin,
                end: widget.gradientEnd,
              ),
            ),
            child: (widget.child != null && !widget.isLoading)
                ? widget.child
                : Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(widget.cornerRadius),
                    ),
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
                                      ),
                                    ),
                                    const SizedBox(width: 8.0),
                                    Text(
                                      widget.loadingText,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.grey400,
                                      ),
                                    ),
                                  ],
                                )
                              : SizedBox(
                                  width: widget.height / 2,
                                  height: widget.height / 2,
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                        : Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: widget.textHorizontalPadding,
                              vertical: widget.textVerticalPadding,
                            ),
                            child: Text(
                              widget.btnText!,

                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: widget.textColor,
                                fontSize: widget.textSize,
                                fontWeight: widget.fontWeight,
                              ),
                            ),
                          ),
                  ),
          ),
        ),
      ),
    );
  }
}
