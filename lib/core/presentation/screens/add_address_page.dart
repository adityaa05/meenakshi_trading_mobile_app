import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/providers/product_providers.dart';
import 'package:meenakshitrading/services/secure_storage_service.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
import 'package:meenakshitrading/shared/widgets/primary_button.dart';
import 'package:meenakshitrading/shared/widgets/primary_text_field.dart';

import '../../../shared/theme/app_colors.dart';

class AddAddressPage extends ConsumerStatefulWidget {
  final int? retailerId;
  const AddAddressPage({super.key, this.retailerId});

  @override
  ConsumerState<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends ConsumerState<AddAddressPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final countryController = TextEditingController(text: "India");

  String? selectedState;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: "Add New Address",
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
                      controller: firstNameController,
                      label: "First Name",
                      hintText: "Enter first name",
                      validator: (str) => str!.isEmpty ? "Required" : null,
                    ),
                    16.hGap(),
                    PrimaryTextField(
                      controller: lastNameController,
                      label: "Last Name",
                      hintText: "Enter last name",
                      validator: (str) => str!.isEmpty ? "Required" : null,
                    ),
                    16.hGap(),
                    PrimaryTextField(
                      controller: emailController,
                      label: "Email",
                      inputType: TextInputType.emailAddress,
                      hintText: "Enter email address",
                      validator: (str) => validateEmail(str),
                    ),
                    16.hGap(),
                    PrimaryTextField(
                      controller: phoneController,
                      label: "Contact Number",
                      inputType: TextInputType.phone,
                      hintText: "Enter phone number",
                      validator: (str) =>
                          str!.isEmpty ? "Phone number required" : null,
                    ),
                    16.hGap(),
                    PrimaryTextField(
                      controller: addressController,
                      label: "Address",
                      hintText: "Enter full address",
                      maxLines: 3,
                      validator: (str) =>
                          str!.isEmpty ? "Address required" : null,
                    ),
                    16.hGap(),
                    // PrimaryTextField(
                    //   controller: stateController,
                    //   label: "State",
                    //   hintText: "Enter state",
                    //   validator: (str) =>
                    //       str!.isEmpty ? "State required" : null,
                    // ),
                    Text(
                      "State",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      initialValue: selectedState,
                      style: Theme.of(context).textTheme.bodyMedium,
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: "Select State",
                        fillColor: Colors.white,
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Theme.of(context).colorScheme.error,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: AppColors.grey300,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: [
                        DropdownMenuItem(
                          value: "Maharashtra",
                          child: Text("Maharashtra"),
                        ),
                        DropdownMenuItem(
                          value: "Gujarat",
                          child: Text("Gujarat"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedState = value;
                        });
                      },
                      validator: (value) =>
                          value == null ? "State required" : null,
                    ),
                    16.hGap(),
                    PrimaryTextField(
                      controller: countryController,
                      label: "Country",
                      hintText: "Enter country",
                      validator: (str) =>
                          str!.isEmpty ? "Country required" : null,
                    ),
                    16.hGap(),

                    32.hGap(),
                    PrimaryButton(
                      btnText: "Save Address",
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) return;

                        final payload = {
                          "firstName": firstNameController.text.trim(),
                          "lastName": lastNameController.text.trim(),
                          "email": emailController.text.trim(),
                          "contactNumber": phoneController.text.trim(),
                          "address": addressController.text.trim(),
                          "state": selectedState,
                          "country": countryController.text.trim(),
                          "isDefault": 1,
                        };

                        final result = await ref
                            .read(myAddressProvider)
                            .addAddress(
                              context,
                              payload: payload,
                              retailerId:
                                  widget.retailerId ??
                                  secureStorage.getRetailerId(),
                            );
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
