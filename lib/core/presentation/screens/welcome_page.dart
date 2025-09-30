import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/shared/theme/app_assets.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/theme/app_constants.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_local_image_view.dart';
import 'package:meenakshitrading/shared/widgets/primary_button.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              (context.height() * .07).hGap(),
              CustomLocalImageView(
                assetName: AppAssets.welcomeImg,
                width: null,
                height: null,
              ),
              16.hGap(),
              // Welcome Text
              Text(
                "Welcome to",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              4.hGap(),
              Text(
                AppConstants.appName,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              8.hGap(),
              Text(
                "Your complete plumbing solutions\npartner",
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              24.hGap(),
              Text(
                "Login As",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: PrimaryButton(
                      btnText: 'Sales Person',
                      onPressed: () {
                        // Navigate to sales person login
                        GoRouter.of(context).pushNamed(RoutesConstant.login);
                      },
                      colorLight: AppColors.colorSecondary,
                      colorDark: AppColors.primarySwatch.shade400,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: PrimaryButton(
                      btnText: 'Retailer',
                      onPressed: () {
                        // Navigate to retailer login
                        GoRouter.of(context).pushNamed(RoutesConstant.login);
                      },
                    ),
                  ),
                ],
              ),
              16.hGap(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: context.width() * .35,
                    height: 1,
                    color: AppColors.grey300,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text("OR"),
                  ),
                  Container(
                    width: context.width() * .35,
                    height: 1,
                    color: AppColors.grey300,
                  ),
                ],
              ),

              TextButton(
                onPressed: () {
                  GoRouter.of(context).pushNamed(RoutesConstant.registration);
                },
                child: Text("Create an account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
