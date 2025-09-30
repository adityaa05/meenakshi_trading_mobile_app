import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/services/secure_storage_service.dart';
import 'package:meenakshitrading/shared/theme/app_assets.dart';
import 'package:meenakshitrading/shared/theme/app_constants.dart';
import 'package:meenakshitrading/shared/theme/app_theme.dart';
import 'package:meenakshitrading/shared/widgets/custom_local_image_view.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(appThemeProvider.notifier).getCurrentTheme();
      Future.delayed(const Duration(seconds: 5)).then((_) {
        if (context.mounted) {
          var nextRoute = RoutesConstant.welcome;
          if (secureStorage.getBool(AppConstants.isInitialLaunchDone) ==
              false) {
            nextRoute = RoutesConstant.welcome;
          }

          if (secureStorage.isLoggedIn()) {
            nextRoute = RoutesConstant.dashboard;
          }

          // ignore: use_build_context_synchronously
          GoRouter.of(context).goNamed(nextRoute);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.splashBackground, fit: BoxFit.cover),
          Container(
            color: Colors.white.withValues(alpha: 0.85), // subtle overlay
          ),
          Center(
            child: CustomLocalImageView(
              width: null,
              height: null,
              assetName: AppAssets.appLogo,
            ),
          ),
        ],
      ),
    );
  }
}
