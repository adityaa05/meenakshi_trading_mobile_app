import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class PrimaryDropdownField extends StatelessWidget {
  final String? label;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?> onChanged;
  final bool isEnabled;
  final double borderRadius;
  final Color? borderColor;

  const PrimaryDropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.isEnabled = true,
    this.borderRadius = 8,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DropdownButtonFormField<String>(
      initialValue: value,
      items: items,
      onChanged: isEnabled ? onChanged : null,
      isExpanded: true,
      style: theme.textTheme.bodyMedium,
      decoration: InputDecoration(
        isDense: true,
        labelText: label,
        labelStyle: AppTextStyles.bodyMedium,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderColor ?? AppColors.grey300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: borderColor ?? theme.colorScheme.primary,
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: borderColor ?? AppColors.grey400,
            width: 1,
          ),
        ),
      ),
      icon: const Icon(Icons.arrow_drop_down_rounded),
      dropdownColor: AppColors.white,
    );
  }
}
