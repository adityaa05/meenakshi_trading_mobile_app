import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/network_connectivity_service.dart';
import '../theme/app_colors.dart';
import 'custom_container.dart';
import 'expanded_view.dart';

///[NetworkConnectivityWidget] is being used to show the current network status of the device. This widget can be used anywhere
///to notify user about the current status of the device so that the user knows that the data is being shown is mostly offline.
///
///This widget uses [networkConnectivityProvider] which a riverpod provider that changes the UI upon network state changes.
class NetworkConnectivityWidget extends StatelessWidget {
  const NetworkConnectivityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final isConnected = ref.watch(networkConnectivityProvider);

        String message;
        Color backgroundColor;

        if (isConnected) {
          message = "You're online";
          backgroundColor = AppColors.successColor;
        } else {
          message = "No internet connection";
          backgroundColor = AppColors.errorColor;
        }

        return ExpandedView(
          expand: !isConnected,
          child: CustomContainer(
            radius: 0,
            verticalPadding: 8,
            color: backgroundColor,
            textColor: AppColors.white,
            width: double.infinity,
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        );
      },
    );
  }
}
