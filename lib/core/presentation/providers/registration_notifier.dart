import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meenakshitrading/core/domain/repositories/auth_repository.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/shared/utility/ui_utils.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/utility/base_notifier.dart';
import '../../../shared/utility/bottom_sheet_utils.dart';
import '../../../shared/widgets/primary_button.dart';

class RegistrationNotifier extends BaseNotifier {
  RegistrationNotifier(this._authRepository);
  final AuthRepository _authRepository;

  File? gstFile;
  File? panFile;
  File? aadhaarFile;

  final businessController = TextEditingController();
  final personController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final gstinController = TextEditingController();

  // Future<void> pickFile(String type) async {
  //   final result = await FilePicker.platform.pickFiles(
  //     type: FileType.custom,
  //     allowedExtensions: ['jpg', 'png', 'pdf'],
  //   );
  //   if (result != null && result.files.single.path != null) {
  //     final picked = result.files.single;
  //     final file = File(picked.path!);

  //     // Check file size (max 2 MB)
  //     const maxSize = 2 * 1024 * 1024; // 2 MB in bytes
  //     if (picked.size > maxSize) {
  //       // Handle error gracefully
  //       debugLog("File too large: ${picked.size} bytes");
  //       // You can also show a snackbar/toast/dialog here
  //       // Example:
  //       showToast("File size must be less than 2 MB");
  //       return;
  //     }

  //     if (type == "gst") gstFile = file;
  //     if (type == "pan") panFile = file;
  //     if (type == "aadhaar") aadhaarFile = file;
  //     notifyListeners();
  //   }
  // }

  Future<void> pickFileWithOption(BuildContext context, String type) async {
    BottomModalSheet.imagePickerOption(
      context,
      onFileClick: () async {
        final result = await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['jpg', 'png', 'pdf'],
        );
        if (result != null && result.files.single.path != null) {
          final file = File(result.files.single.path!);
          _handlePickedFile(file, type, size: result.files.single.size);
        }
      },
      onCameraClick: () async {
        final picker = ImagePicker();
        final picked = await picker.pickImage(source: ImageSource.camera);
        if (picked != null) {
          _handlePickedFile(File(picked.path), type);
        }
      },
    );
  }

  void _handlePickedFile(File file, String type, {int? size}) {
    // Check file size (max 2 MB)
    const maxSize = 2 * 1024 * 1024;
    if (size != null && size > maxSize) {
      debugLog("File too large: $size bytes");
      showToast("File size must be less than 2 MB");
      return;
    }

    if (type == "gst") gstFile = file;
    if (type == "pan") panFile = file;
    if (type == "aadhaar") aadhaarFile = file;
    notifyListeners();
  }

  removeAadhaarFile() {
    aadhaarFile = null;
    notifyListeners();
  }

  removeGSTFile() {
    gstFile = null;
    notifyListeners();
  }

  removePANFile() {
    panFile = null;
    notifyListeners();
  }

  final registrationFormKey = GlobalKey<FormState>();

  Future<void> submitRegistration(BuildContext context) async {
    if (!registrationFormKey.currentState!.validate()) {
      return;
    }

    if (panFile == null || aadhaarFile == null) {
      showToast("Mentioned documents are required ( PAN, Aadhaar)");
      return;
    }
    // ✅ GST validation (both or none)
    final gstin = gstinController.text.trim();
    final gstFileProvided = gstFile != null;
    final gstinProvided = gstin.isNotEmpty;

    if (gstinProvided ^ gstFileProvided) {
      // XOR = only one provided
      showToast("Please provide both GST Number and GST Document");
      return;
    }

    showLoaderDialog(
      context,
      "Please wait, while we are registering your account",
    );
    final fields = {
      "business_name": businessController.text.trim(),
      "contact_person": personController.text.trim(),
      "contact_email": emailController.text.trim(),
      "contact_number": phoneController.text.trim(),
      "user_type": "Retailer",
    };
    if (gstinProvided) {
      fields["gstin"] = gstin;
    }

    final result = await _authRepository.registerAsRetailer(
      fields: fields,
      files: {
        if (gstFileProvided) "gst": gstFile!,
        if (panFile != null) "pan": panFile!,
        if (aadhaarFile != null) "aadhaar": aadhaarFile!,
      },
    );
    if (!context.mounted) return;
    GoRouter.of(context).pop();
    if (result) {
      if (context.mounted) {
        _showSuccessModal(context);
      }
    }
  }

  void _showSuccessModal(BuildContext context) {
    BottomModalSheet.customChild(
      context,
      Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🎉 Success animation/icon
            Icon(
              Icons.celebration_rounded,
              color: AppColors.successColor,
              size: 80,
            ),
            16.hGap(),

            // 🎯 Heading
            Text(
              "Registration Successful!",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.successColor,
              ),
              textAlign: TextAlign.center,
            ),
            12.hGap(),

            // 📝 Info text
            Text(
              "Welcome to Meenakshi Trading!\n"
              "Your account has been created successfully. "
              "Our team will verify your documents shortly. "
              "Once approved, you’ll be notified and can start placing orders.",
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: context.primaryColor()),
              textAlign: TextAlign.center,
            ),
            24.hGap(),

            // 🚀 Primary action
            PrimaryButton(
              btnText: "Go to Login",
              onPressed: () {
                GoRouter.of(context).pop(); // close modal
                GoRouter.of(context).pop(); // back to login screen
                GoRouter.of(context).pushNamed(RoutesConstant.login);
              },
            ),

            12.hGap(),

            // ✨ Optional secondary action
            TextButton(
              onPressed: () {
                GoRouter.of(context).pop();
                GoRouter.of(context).pop();
              },
              child: Text(
                "Maybe Later",
                style: TextStyle(color: AppColors.colorSecondary),
              ),
            ),
          ],
        ),
      ),
      isCancelable: false,
    );
  }

  @override
  void dispose() {
    businessController.dispose();
    personController.dispose();
    emailController.dispose();
    phoneController.dispose();
    gstinController.dispose();
    super.dispose();
  }
}
