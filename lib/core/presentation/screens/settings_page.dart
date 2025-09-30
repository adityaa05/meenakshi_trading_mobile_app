import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_image_view.dart';
import 'package:meenakshitrading/shared/widgets/ripple_widget.dart';
import 'package:meenakshitrading/shared/widgets/theme_mode_switch.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: CustomAppBar(
      //   onBackPressed: () {
      //     GoRouter.of(context).pop();
      //   },
      //   title: "Settings",
      // ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SettingsHeader(),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ThemeModeSwitch(),
                8.hGap(),
                _buildSettingMenuItem(
                  context,
                  icon: Icons.medical_information_rounded,
                  label: "My Health Data",
                  onPressed: () {},
                ),
                _buildSettingMenuItem(
                  context,
                  icon: Icons.bluetooth_connected_rounded,
                  label: "My Device",
                  onPressed: () {},
                ),

                _buildSettingMenuItem(
                  context,
                  icon: Icons.calculate_rounded,
                  label: "Unit",
                  onPressed: () {},
                ),
                _buildSettingMenuItem(
                  context,
                  icon: Icons.help_rounded,
                  label: "Help",
                  onPressed: () {},
                ),
                _buildSettingMenuItem(
                  context,
                  icon: Icons.info_rounded,
                  label: "About",
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildSettingMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required onPressed,
  }) {
    return Ripple(
      rippleSplashColor: Colors.transparent,
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              icon,
              color: context.isDarkMode()
                  ? AppColors.primarySwatch.shade200
                  : AppColors.primarySwatch,
            ),
            8.wGap(),
            Expanded(
              child: Text(label, style: Theme.of(context).textTheme.bodyLarge),
            ),
            4.wGap(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 20,
              color: context.getAdaptiveLightGrey(),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsHeader extends StatelessWidget {
  const SettingsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.colorPrimary, AppColors.primarySwatch.shade700],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      child: Row(
        children: [
          Hero(
            tag: "profile-photo",
            child: CustomImageView(
              url:
                  "https://nursinginstitutegoa.org/wp-content/uploads/2016/01/tutor-8.jpg",
              height: 100,
              width: 100,
              cornerRadius: 50,
            ),
          ),
          12.wGap(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Ashwin Kumar",
                  style: AppTextStyles.titleSmall.copyWith(
                    color: AppColors.white,
                  ),
                ),
                5.hGap(),
                Text(
                  "+91 8655898559",
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.grey200,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
