import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_container.dart';

class BluetoothButton extends StatelessWidget {
  const BluetoothButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      radius: 12,
      margin: const EdgeInsets.all(16),
      verticalPadding: 8,
      horizontalPadding: 8,
      child: Row(
        children: [
          Icon(
            Icons.bluetooth_disabled_rounded,
            color: context.getAdaptiveLightGrey(),
          ),
          8.wGap(),
          Expanded(
            child: Text(
              "Bluetooth off",
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
          Text(
            "Please turn on bluetooth",
            style: AppTextStyles.bodySmall.copyWith(
              color: context.getAdaptiveLightGrey(),
            ),
          ),
        ],
      ),
    );
  }
}
