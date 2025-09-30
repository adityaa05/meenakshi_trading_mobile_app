import 'dart:io' show Platform; // 👈 add this

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/core/presentation/screens/cart_page.dart';
import 'package:meenakshitrading/core/presentation/screens/my_account_page.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_local_image_view.dart';
import 'package:meenakshitrading/shared/widgets/keep_alive_page.dart';
import 'package:meenakshitrading/shared/widgets/network_connectivity_widget.dart';
import 'package:new_version_plus/new_version_plus.dart';

import '../../../shared/theme/app_assets.dart';
import '../../../shared/theme/app_colors.dart';
import '../../domain/providers/product_providers.dart';
import 'category_page.dart';
import 'home_page.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  DateTime? _lastBackPressed;

  Future<bool> _handleAndroidBack(
    int currentPage,
    void Function(int) setPage,
  ) async {
    // If not on Home → navigate to Home first
    if (currentPage != 0) {
      setPage(0);
      return false;
    }

    // If already on Home → handle double-back exit
    final now = DateTime.now();
    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Press back again to exit"),
            duration: Duration(seconds: 2),
          ),
        );
      }

      return false;
    }

    return true; // Exit app
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkForUpdate();
    });
  }

  Future<void> _checkForUpdate() async {
    final newVersion = NewVersionPlus(
      androidId: "com.app.meenakshitrading", // Android package name
      iOSId: "com.app.meenakshitrading", // iOS Bundle ID
    );

    try {
      final status = await newVersion.getVersionStatus();

      if (status != null && status.canUpdate) {
        if (mounted) {
          newVersion.showUpdateDialog(
            context: context,
            versionStatus: status,
            dialogTitle: "Update Available 🚀",
            dialogText:
                "A new version of Meenakshi Trading is available!\n\n"
                "Current version: ${status.localVersion}\n"
                "Latest version: ${status.storeVersion}\n\n"
                "Update now to enjoy the latest features, improvements, and fixes.",
            updateButtonText: "Update Now",
            dismissButtonText: "Later",
          );
        }
      }
    } catch (e) {
      debugLog("Update check failed: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final dashboard = ref.watch(dashboardProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        _checkForUpdate();

        if (Platform.isAndroid) {
          final shouldExit = await _handleAndroidBack(
            dashboard.currentPage,
            dashboard.setPage,
          );
          if (shouldExit) {
            SystemNavigator.pop(); // ✅ closes the app on Android
          }
        } else if (Platform.isIOS) {
          // 👇 On iOS, skip snackbar & exit handling.
          // Just go back to Home tab if not there.
          if (dashboard.currentPage != 0) {
            dashboard.setPage(0);
          }
          // Do nothing else → user can swipe up to quit
        }
      },
      child: Scaffold(
        body: PageView(
          controller: dashboard.pageController,
          onPageChanged: dashboard.onPageChanged,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            KeepAlivePage(child: HomePage()),
            KeepAlivePage(child: CategoryPage()),
            KeepAlivePage(child: CartPage()),
            KeepAlivePage(child: MyAccountPage()),
          ],
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomNavigationBar(
              currentIndex: dashboard.currentPage,
              onTap: dashboard.setPage,
              type: BottomNavigationBarType.fixed,
              selectedLabelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.colorPrimary,
              ),
              items: [
                BottomNavigationBarItem(
                  icon: CustomLocalImageView(
                    assetName: AppAssets.homeIcon,
                    color: dashboard.currentPage == 0
                        ? AppColors.colorSecondary
                        : null,
                  ),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: CustomLocalImageView(
                    assetName: AppAssets.categoryIcon,
                    color: dashboard.currentPage == 1
                        ? AppColors.colorSecondary
                        : null,
                  ),
                  label: 'Category',
                ),
                BottomNavigationBarItem(
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CustomLocalImageView(
                        assetName: AppAssets.cartIcon,
                        color: dashboard.currentPage == 2
                            ? AppColors.colorSecondary
                            : null,
                      ),
                      Positioned(
                        left: -4,
                        child: Consumer(
                          builder: (context, ref, _) {
                            final count = ref.watch(cartProvider).items.length;
                            if (count == 0) {
                              return const SizedBox.shrink();
                            }
                            return Badge.count(count: count);
                          },
                        ),
                      ),
                    ],
                  ),
                  label: 'Cart',
                ),
                BottomNavigationBarItem(
                  icon: CustomLocalImageView(
                    assetName: AppAssets.accountIcon,
                    color: dashboard.currentPage == 3
                        ? AppColors.colorSecondary
                        : null,
                  ),
                  label: 'My Account',
                ),
              ],
            ),
            const NetworkConnectivityWidget(),
          ],
        ),
      ),
    );
  }
}
