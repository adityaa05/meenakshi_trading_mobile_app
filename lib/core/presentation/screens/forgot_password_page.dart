import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/primary_text_field.dart';
import '../../domain/providers/auth_providers.dart';

class ForgotPasswordPage extends ConsumerWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(forgotPasswordProvider);
    final state = ref.read(forgotPasswordProvider);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: notifier.forgotPasswordFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BackButton(),
                (context.height() * .05).hGap(),
                Text(
                  state.resetSent ? "Check Your Email" : "Forgot Password",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                8.hGap(),
                Text(
                  state.resetSent
                      ? "We’ve sent a password reset link to your \"${notifier.emailController.text}\". Please check your inbox and follow the instructions."
                      : "Enter your email address below and we’ll send you a reset link.",
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                24.hGap(),
                if (!state.resetSent) ...[
                  PrimaryTextField(
                    label: "Email",
                    controller: notifier.emailController,
                    validator: notifier.validateEmail,
                    hintText: "Enter your registered email",
                    inputType: TextInputType.emailAddress,
                  ),
                  24.hGap(),
                  PrimaryButton(
                    onPressed: state.isLoading
                        ? null
                        : () => notifier.sendResetLink(context),
                    btnText: state.isLoading ? "Sending..." : "Send Reset Link",
                  ),
                ] else ...[
                  Center(
                    child: const Icon(
                      Icons.mark_email_read_rounded,
                      color: AppColors.successColor,
                      size: 80,
                    ),
                  ),
                  24.hGap(),
                  Center(
                    child: TextButton(
                      child: Text("Back to Login"),
                      onPressed: () {
                        notifier.reset();
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
