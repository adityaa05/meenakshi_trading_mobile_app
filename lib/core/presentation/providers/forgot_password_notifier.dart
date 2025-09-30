import 'package:flutter/material.dart';
import 'package:meenakshitrading/core/domain/repositories/auth_repository.dart';
import 'package:meenakshitrading/shared/utility/base_notifier.dart';
import 'package:meenakshitrading/shared/utility/ui_utils.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

class ForgotPasswordNotifier extends BaseNotifier {
  ForgotPasswordNotifier(this._authRepository);
  final AuthRepository _authRepository;

  final emailController = TextEditingController();
  final forgotPasswordFormKey = GlobalKey<FormState>();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _resetSent = false;
  bool get resetSent => _resetSent;

  String? validateEmail(String? value) {
    if (value.validate() == false) {
      return "Email is required";
    } else if (!value.isValidEmail()) {
      return "Please enter a valid email address";
    }
    return null;
  }

  Future<void> sendResetLink(BuildContext context) async {
    removeFocus();
    if (forgotPasswordFormKey.currentState?.validate() == true) {
      _isLoading = true;
      notifyListeners();

      _resetSent = await _authRepository.forgotPassword(
        email: emailController.text,
      );
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    emailController.clear();
    _resetSent = false;
    _isLoading = false;
    notifyListeners();
  }
}
