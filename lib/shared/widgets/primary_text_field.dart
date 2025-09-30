import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import 'ripple_widget.dart';

class PrimaryTextField extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType? inputType;
  final bool obscureText;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final String? hintText;
  final VoidCallback? onSuffixIconTap;
  final bool isReadOnly;
  final int? length;
  final Color? backgroundColor;
  final int maxLines;
  final List<TextInputFormatter>? inputFormatter;
  final Color? textColor;
  final bool hasBorder;
  final double horizontalMargin;
  final double topMargin;
  final FocusNode? focusNode;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool showDropDownIcon;
  final VoidCallback? onTap;
  final bool isDisabled;
  final bool isFloatingLabel;
  final TextAlign textAlign;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final String? secondaryHintText;
  final Color? borderColor;
  final Color? hintTextColor;
  final double borderRadius;
  final bool isUnderlineBorder;
  final EdgeInsetsGeometry? contentPadding;
  final Function(String)? onFieldSubmitted;
  final String? label;

  const PrimaryTextField({
    super.key,
    this.controller,
    this.inputType,
    this.label,
    this.obscureText = false,
    this.onChanged,
    this.validator,
    this.onSuffixIconTap,
    this.hintText,
    this.isReadOnly = false,
    this.hasBorder = true,
    this.isFloatingLabel = false,
    this.isUnderlineBorder = false,
    this.length,
    this.inputFormatter,
    this.maxLines = 1,
    this.focusNode,
    this.textColor,

    this.backgroundColor = AppColors.white,
    this.horizontalMargin = 0.0,
    this.topMargin = 0,
    this.prefixIcon,
    this.suffixIcon,
    this.showDropDownIcon = false,
    this.onTap,
    this.isDisabled = false,
    this.textAlign = TextAlign.start,
    this.textCapitalization = TextCapitalization.sentences,
    this.secondaryHintText,
    this.textInputAction,
    this.borderColor,
    this.hintTextColor,
    this.borderRadius = 8.0,
    this.contentPadding,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final inputDecoration = buildInputDecoration(hintText, theme, context);

    return Container(
      padding: EdgeInsets.only(
        right: horizontalMargin,
        left: horizontalMargin,
        top: topMargin,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null) ...[
            Text(
              label!,
              style: theme.textTheme.labelLarge?.copyWith(
                color: textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
          ],
          Ripple(
            onTap: onTap,
            rippleRadius: 0,
            child: IgnorePointer(
              ignoring: isReadOnly,
              child: TextFormField(
                style: theme.textTheme.bodyMedium?.copyWith(color: textColor),
                textAlign: textAlign,
                focusNode: focusNode,
                controller: controller,
                keyboardType: inputType,
                obscureText: obscureText,
                maxLines: maxLines,
                maxLength: length,
                onChanged: onChanged,
                readOnly: isReadOnly,
                onFieldSubmitted: onFieldSubmitted,
                validator: validator,
                inputFormatters: inputFormatter,
                decoration: inputDecoration,
                textInputAction: textInputAction,
                textCapitalization: textCapitalization,
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration buildInputDecoration(
    String? hintText,
    ThemeData theme,
    BuildContext context,
  ) {
    return InputDecoration(
      counterText: "",
      isDense: true,
      contentPadding:
          contentPadding ??
          const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      filled: backgroundColor != null,
      fillColor: backgroundColor,
      labelText: isFloatingLabel ? hintText : null,
      hintText: isFloatingLabel ? secondaryHintText : hintText,
      hintStyle: theme.textTheme.bodyMedium?.copyWith(
        color: hintTextColor ?? AppColors.commonHintColor,
        fontSize: 15,
      ),
      floatingLabelStyle: theme.textTheme.bodyMedium,
      labelStyle: theme.textTheme.bodyMedium?.copyWith(
        fontSize: 15,
        color: AppColors.grey400,
      ),
      errorMaxLines: 5,
      errorStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.errorColor),
      floatingLabelBehavior: isFloatingLabel
          ? FloatingLabelBehavior.auto
          : FloatingLabelBehavior.never,
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: borderColor ?? theme.colorScheme.primary,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: theme.colorScheme.error, width: 1),
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      border: hasBorder
          ? OutlineInputBorder(
              borderSide: BorderSide(
                color: borderColor ?? AppColors.grey300,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(borderRadius),
            )
          : isUnderlineBorder
          ? UnderlineInputBorder(
              borderSide: BorderSide(
                color: borderColor ?? AppColors.grey300,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(borderRadius),
            )
          : OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
      enabledBorder: isDisabled
          ? OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(borderRadius),
            )
          : hasBorder
          ? OutlineInputBorder(
              borderSide: BorderSide(
                color: borderColor ?? AppColors.grey300,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(borderRadius),
            )
          : isUnderlineBorder
          ? UnderlineInputBorder(
              borderSide: BorderSide(
                color: borderColor ?? AppColors.grey300,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(borderRadius),
            )
          : OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
      // prefixIconConstraints: const BoxConstraints(
      //   maxWidth: 16.0,
      //   maxHeight: 16,
      // ),
      // prefix: prefixIcon,
      // prefixIcon: prefixIcon,
      prefixIcon: prefixIcon,
      prefixIconConstraints: prefixIcon != null
          ? const BoxConstraints(minWidth: 0, minHeight: 0)
          : null,

      suffixIconConstraints: suffixIcon != null
          ? const BoxConstraints(minWidth: 0, minHeight: 0)
          : null,
      suffixIcon: showDropDownIcon && !isDisabled
          ? Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.grey400)
          : suffixIcon,
    );
  }
}
