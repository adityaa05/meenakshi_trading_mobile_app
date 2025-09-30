import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/shared/utility/base_notifier.dart';
import 'package:meenakshitrading/shared/utility/ui_utils.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/utility/bottom_sheet_utils.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../domain/repositories/auth_repository.dart';

class LoginNotifier extends BaseNotifier {
  LoginNotifier(this.authRepository);
  final AuthRepository authRepository;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final loginFormKey = GlobalKey<FormState>();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // "email":"alice@example.com",//for retailer
  // "password": "123"

  // "email":"john6@example.com",//for salesperson
  // "password": "123"

  Future<void> login(BuildContext context) async {
    removeFocus();
    if (loginFormKey.currentState?.validate() == true) {
      _isLoading = true;
      notifyListeners();
      final userData = await authRepository.login(
        email: emailController.text,
        password: passwordController.text,
      );
      _isLoading = false;
      notifyListeners();
      if (userData != null) {
        if (!context.mounted) return;
        showSuccessModal(context);
      }
    }
  }

  void showSuccessModal(BuildContext context) {
    BottomModalSheet.customChild(
      context,
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              color: AppColors.successColor,
              size: 64,
            ),
            12.hGap(),
            Text(
              "Login Successful!",
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            24.hGap(),
            PrimaryButton(
              btnText: "Done",
              onPressed: () {
                GoRouter.of(context).pop();
                GoRouter.of(context).goNamed(RoutesConstant.dashboard);
              },
            ),
          ],
        ),
      ),
      isCancelable: false,
    );
  }
}
