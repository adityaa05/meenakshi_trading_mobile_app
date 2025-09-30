import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/providers/auth_providers.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
import 'package:meenakshitrading/shared/widgets/primary_button.dart';
import 'package:meenakshitrading/shared/widgets/primary_text_field.dart';

class UpdateProfilePage extends ConsumerStatefulWidget {
  const UpdateProfilePage({super.key});

  @override
  ConsumerState<UpdateProfilePage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends ConsumerState<UpdateProfilePage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userData = ref.read(userDataProvider.notifier).getUserData();
      nameController.text = userData?.name ?? "";
      emailController.text = userData?.email ?? "";
      phoneController.text = userData?.phone ?? "";
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    passwordController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: "Update Profile",
            onBackPressed: () => GoRouter.of(context).pop(),
            actionsList: const [],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PrimaryTextField(
                      controller: nameController,
                      label: "Full Name",
                      hintText: "Enter full name",
                      validator: (str) => str!.isEmpty ? "Required" : null,
                    ),
                    16.hGap(),
                    PrimaryTextField(
                      controller: emailController,
                      label: "Email",
                      inputType: TextInputType.emailAddress,
                      hintText: "Enter email address",
                      isDisabled: true,
                      isReadOnly: true,
                      backgroundColor: AppColors.grey200,
                    ),
                    16.hGap(),
                    PrimaryTextField(
                      controller: phoneController,
                      label: "Contact Number",
                      inputType: TextInputType.phone,
                      hintText: "Enter phone number",
                      isDisabled: true,
                      isReadOnly: true,
                      backgroundColor: AppColors.grey200,
                    ),
                    16.hGap(),
                    PrimaryTextField(
                      controller: passwordController,
                      label: "Password",
                      hintText: "Enter password",
                      validator: (str) =>
                          str!.isEmpty ? "Password required" : null,
                    ),
                    32.hGap(),
                    PrimaryButton(
                      btnText: "Update",
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) return;

                        final payload = {
                          "name": nameController.text,
                          "email": emailController.text.trim(),
                          "phone": phoneController.text.trim(),
                          "password": passwordController.text.trim(),
                        };

                        final result = await ref
                            .read(userDataProvider.notifier)
                            .updateUserDetail(context, payload);
                        if (result == true) {
                          if (context.mounted) {
                            GoRouter.of(context).pop();
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
