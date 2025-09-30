import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/primary_button.dart';
import 'package:meenakshitrading/shared/widgets/primary_text_field.dart';

import '../../../shared/widgets/shrink_widget.dart';
import '../../domain/providers/auth_providers.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: ref.read(loginProvider).loginFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                32.hGap(),
                Text(
                  "Login with Email",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                32.hGap(),
                Consumer(
                  builder: (_, WidgetRef ref, __) {
                    final isValidEmail = ref.watch(validEmailState);
                    return PrimaryTextField(
                      label: "Email",
                      inputType: TextInputType.emailAddress,
                      textCapitalization: TextCapitalization.none,
                      hintText: "Enter your email",
                      controller: ref.read(loginProvider).emailController,
                      onChanged: (value) {
                        if (value.length < 8) return;
                        ref.read(validEmailState.notifier).state = value
                            .isValidEmail();
                      },
                      borderColor: isValidEmail ? AppColors.successColor : null,
                      suffixIcon: isValidEmail
                          ? const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8.0),
                              child: Icon(
                                Icons.check_circle_outline_rounded,
                                color: AppColors.successColor,
                              ),
                            )
                          : null,
                      validator: (str) => validateEmail(str),
                    );
                  },
                ),
                20.hGap(),
                Consumer(
                  builder: (_, WidgetRef ref, __) {
                    final isPasswordVisible = ref.watch(passwordVisibleState);

                    return PrimaryTextField(
                      label: "Password",
                      inputType: TextInputType.visiblePassword,
                      hintText: "Enter your password",
                      controller: ref.read(loginProvider).passwordController,
                      obscureText: !isPasswordVisible,
                      validator: (str) {
                        if (str.validate() == false) {
                          return "Password is required";
                          // } else if (value!.length < 6) {
                          // return "Password must be at least 6 characters";
                        }
                        return null;
                      },

                      suffixIcon: ShrinkWidget(
                        onPressed: () {
                          ref.read(passwordVisibleState.notifier).state = !ref
                              .read(passwordVisibleState);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: isPasswordVisible
                                ? AppColors.colorPrimary
                                : AppColors.grey400,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                8.hGap(),
                Align(
                  alignment: Alignment.centerRight,
                  child: ShrinkWidget(
                    onPressed: () {
                      GoRouter.of(
                        context,
                      ).pushNamed(RoutesConstant.forgotPassword);
                    },
                    child: Text(
                      "Forgot Password?",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
                32.hGap(),
                Consumer(
                  builder: (_, WidgetRef ref, __) {
                    return PrimaryButton(
                      isLoading: ref.watch(loginProvider).isLoading,
                      onPressed: () async {
                        await ref.read(loginProvider).login(context);
                      },
                      btnText: "Login",
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
