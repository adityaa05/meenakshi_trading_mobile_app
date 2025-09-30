import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/providers/auth_providers.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/services/secure_storage_service.dart';
import 'package:meenakshitrading/shared/globals.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
import 'package:meenakshitrading/shared/widgets/custom_container.dart';
import 'package:meenakshitrading/shared/widgets/primary_button.dart';
import 'package:meenakshitrading/shared/widgets/shrink_widget.dart';

class MyAccountPage extends StatelessWidget {
  const MyAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomAppBar(title: "My Account", actionsList: []),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// PROFILE CARD
                  Consumer(
                    builder: (_, WidgetRef ref, __) {
                      return ref
                          .watch(userDataProvider)
                          .when(
                            data: (data) {
                              return CustomContainer(
                                borderColor: AppColors.grey300,
                                hasBorder: true,
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 28,
                                      backgroundColor: AppColors.colorPrimary
                                          .withValues(alpha: .1),
                                      child: const Icon(
                                        Icons.person,
                                        size: 32,
                                        color: AppColors.colorPrimary,
                                      ),
                                    ),
                                    12.wGap(),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            data?.name ?? "",
                                            style: AppTextStyles.labelLarge
                                                .copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                          Text(
                                            data?.phone ?? "",
                                            style: AppTextStyles.bodySmall
                                                .copyWith(
                                                  color: AppColors.grey600,
                                                ),
                                          ),
                                          Text(
                                            data?.email ?? "",
                                            style: AppTextStyles.bodySmall
                                                .copyWith(
                                                  color: AppColors.grey600,
                                                ),
                                          ),
                                          Text(
                                            "Role: ${data?.roles?.join()}",
                                            style: AppTextStyles.bodySmall
                                                .copyWith(
                                                  color: AppColors.grey600,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    ShrinkWidget(
                                      tooltip: "Edit Profile",
                                      onPressed: () {
                                        GoRouter.of(context).pushNamed(
                                          RoutesConstant.updateProfile,
                                        );
                                      },
                                      child: CircleAvatar(
                                        backgroundColor:
                                            AppColors.primarySwatch.shade50,
                                        child: Icon(
                                          Icons.edit,
                                          color: AppColors.grey500,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            error: (e, st) {
                              return Text(e.toString());
                            },
                            loading: () => const CustomContainer(
                              borderColor: AppColors.grey300,
                              hasBorder: true,
                              height: 80,
                              child: Center(child: CircularProgressIndicator()),
                            ),
                          );
                    },
                  ),
                  20.hGap(),

                  /// SECTION: Account Settings
                  Text(
                    "Account Settings",
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.colorPrimary,
                    ),
                  ),
                  12.hGap(),
                  _accountTile(
                    icon: Icons.shopping_bag,
                    label: "My Orders",
                    subtitle: "Track, return or buy again",
                    onClick: () {
                      GoRouter.of(context).pushNamed(RoutesConstant.myOrders);
                    },
                  ),
                  if (secureStorage.getUserType() == "retailer")
                    _accountTile(
                      icon: Icons.location_on,
                      label: "My Addresses",
                      subtitle: "Manage delivery locations",
                      onClick: () {
                        GoRouter.of(
                          context,
                        ).pushNamed(RoutesConstant.myAddress);
                      },
                    ),
                  _accountTile(
                    icon: Icons.notifications,
                    label: "Notifications",
                    subtitle: "Alerts & messages",
                    onClick: () {
                      GoRouter.of(
                        context,
                      ).pushNamed(RoutesConstant.notifications);
                    },
                  ),
                  20.hGap(),

                  /// SECTION: Support
                  Text(
                    "Support",
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.colorPrimary,
                    ),
                  ),
                  12.hGap(),
                  _accountTile(
                    icon: Icons.help_outline,
                    label: "Help Center",
                    subtitle: "FAQs & contact us",
                    onClick: () {
                      GoRouter.of(context).pushNamed(RoutesConstant.contactUs);
                    },
                  ),
                  _accountTile(
                    icon: Icons.policy,
                    label: "Privacy Policy",
                    subtitle: "Manage your data & security",
                    onClick: () {
                      openUrl(
                        "https://onlinedemo.work/menakshitrading/privacy-policy.html",
                      );
                    },
                  ),
                  _accountTile(
                    icon: Icons.article,
                    label: "Terms & Conditions",
                    subtitle: "Review our terms of service",
                    onClick: () {
                      openUrl(
                        "https://onlinedemo.work/menakshitrading/terms-conditions.html",
                      );
                    },
                  ),
                  24.hGap(),
                  Center(
                    child: Consumer(
                      builder: (_, WidgetRef ref, __) {
                        return PrimaryButton(
                          onPressed: () {
                            ref
                                .read(userDataProvider.notifier)
                                .performLogout(context);
                          },
                          radius: 12,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.logout, color: Colors.white),
                                const SizedBox(width: 5),
                                Text("Logout"),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Center(
                      child: Text(
                        "Made with ❤️ in India",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      "Version : $currentAppVersion",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  16.hGap(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Reusable tile
  Widget _accountTile({
    required IconData icon,
    required String label,
    String? subtitle,
    VoidCallback? onClick,
  }) {
    return CustomContainer(
      margin: const EdgeInsets.only(bottom: 12),
      borderColor: AppColors.grey300,
      onClick: onClick,
      child: Row(
        children: [
          Icon(icon, color: AppColors.colorPrimary),
          12.wGap(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.labelMedium),
                if (subtitle != null)
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.grey600,
                    ),
                  ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: AppColors.grey400,
          ),
        ],
      ),
    );
  }
}
