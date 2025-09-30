import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_container.dart';
import 'package:meenakshitrading/shared/widgets/primary_button.dart';
import 'package:meenakshitrading/shared/widgets/primary_text_field.dart';
import 'package:meenakshitrading/shared/widgets/shrink_widget.dart';

import '../../domain/providers/auth_providers.dart';

class RegistrationPage extends ConsumerWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(registrationProvider);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: notifier.registrationFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const BackButton(),
                    const Spacer(),
                    Text(
                      "As Retailer",
                      style: AppTextStyles.labelLarge.copyWith(
                        color: context.primaryColor(),
                      ),
                    ),
                  ],
                ),
                Text(
                  "Registration & KYC",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                Text(
                  "Complete your profile for account verification",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                20.hGap(),

                // Business name
                PrimaryTextField(
                  controller: notifier.businessController,
                  label: "Business Name",
                  inputType: TextInputType.name,
                  hintText: "Enter your business name",
                  validator: (str) => str == null || str.trim().isEmpty
                      ? "Business name is required"
                      : null,
                ),
                20.hGap(),

                // Contact person
                PrimaryTextField(
                  controller: notifier.personController,
                  label: "Contact Person",
                  inputType: TextInputType.name,
                  hintText: "Enter contact person name",
                  validator: (str) => str == null || str.trim().isEmpty
                      ? "Contact person is required"
                      : null,
                ),
                20.hGap(),

                // Email with validation
                Consumer(
                  builder: (_, ref, __) {
                    final isValidEmail = ref.watch(validEmailState);
                    return PrimaryTextField(
                      controller: notifier.emailController,
                      label: "Email Address",
                      inputType: TextInputType.emailAddress,
                      textCapitalization: TextCapitalization.none,
                      hintText: "Enter your email",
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

                // Phone
                PrimaryTextField(
                  controller: notifier.phoneController,
                  label: "Phone Number",
                  inputType: TextInputType.phone,
                  hintText: "Enter phone number",
                  validator: (str) => str == null || str.trim().isEmpty
                      ? "Phone number is required"
                      : null,
                ),
                20.hGap(),

                // GSTIN
                PrimaryTextField(
                  controller: notifier.gstinController,
                  label: "GSTIN",
                  inputType: TextInputType.text,
                  hintText: "Enter GSTIN number",
                  // validator: (str) => str == null || str.trim().isEmpty
                  //     ? "GSTIN is required"
                  //     : null,
                ),
                20.hGap(),

                // File uploads
                CustomContainer(
                  hasBorder: true,
                  boxShadows: const [],
                  borderColor: AppColors.grey300,
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Upload Documents",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Consumer(
                        builder: (_, ref, __) {
                          final gstFile = ref
                              .watch(registrationProvider)
                              .gstFile;
                          return DocumentUploadView(
                            uploadedFileName: gstFile?.path.split('/').last,
                            label: "GST Document",
                            isMandatory: false,
                            onRemove: () {
                              ref.read(registrationProvider).removeGSTFile();
                            },
                            // onClick: () =>
                            // ref.read(registrationProvider).pickFile("gst"),
                            onClick: () => ref
                                .read(registrationProvider)
                                .pickFileWithOption(context, "gst"),
                          );
                        },
                      ),
                      Consumer(
                        builder: (_, ref, __) {
                          final panFile = ref
                              .watch(registrationProvider)
                              .panFile;
                          return DocumentUploadView(
                            uploadedFileName: panFile?.path.split('/').last,
                            label: "PAN Document",
                            onRemove: () {
                              ref.read(registrationProvider).removePANFile();
                            },

                            // onClick: () =>
                            // ref.read(registrationProvider).pickFile("pan"),
                            onClick: () => ref
                                .read(registrationProvider)
                                .pickFileWithOption(context, "pan"),
                          );
                        },
                      ),
                      Consumer(
                        builder: (_, ref, __) {
                          final aadhaarFile = ref
                              .watch(registrationProvider)
                              .aadhaarFile;
                          return DocumentUploadView(
                            uploadedFileName: aadhaarFile?.path.split('/').last,
                            label: "Aadhaar Document",

                            onRemove: () {
                              ref
                                  .read(registrationProvider)
                                  .removeAadhaarFile();
                            },
                            // onClick: () => ref
                            // .read(registrationProvider)
                            // .pickFile("aadhaar"),
                            onClick: () => ref
                                .read(registrationProvider)
                                .pickFileWithOption(context, "aadhaar"),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                32.hGap(),

                // Submit button with loading
                Consumer(
                  builder: (_, ref, __) {
                    return PrimaryButton(
                      onPressed: () async {
                        await ref
                            .read(registrationProvider)
                            .submitRegistration(context);
                      },
                      btnText: "Submit for KYC Verification",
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

class DocumentUploadView extends StatelessWidget {
  final String label;
  final VoidCallback onClick;
  final VoidCallback onRemove;
  final String? uploadedFileName;
  final bool isMandatory;
  const DocumentUploadView({
    super.key,
    required this.uploadedFileName,
    required this.label,
    required this.onClick,
    required this.onRemove,
    this.isMandatory = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        12.hGap(),
        Row(
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: label,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  if (isMandatory)
                    TextSpan(
                      text: " *",
                      style: AppTextStyles.labelLarge.copyWith(
                        color: AppColors.errorColor,
                      ),
                    ),
                ],
              ),
            ),
            const Spacer(),
            if (uploadedFileName != null)
              ShrinkWidget(
                onPressed: onRemove,
                child: Text(
                  "Remove",
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.errorColor,
                  ),
                ),
              ),
          ],
        ),
        8.hGap(),
        CustomContainer(
          width: double.infinity,
          horizontalPadding: 5,
          verticalPadding: 5,
          color: AppColors.grey100,
          onClick: onClick,
          radius: 8,
          boxShadows: const [],
          child: (uploadedFileName != null)
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(uploadedFileName!),
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.file_upload_rounded,
                        color: context.primaryColor(),
                      ),
                      5.hGap(),
                      Text(
                        "Upload PDF, JPG, or PNG",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
