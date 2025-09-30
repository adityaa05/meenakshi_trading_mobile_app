import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/presentation/providers/cart_notifier.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/services/secure_storage_service.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
import 'package:meenakshitrading/shared/widgets/custom_container.dart';
import 'package:meenakshitrading/shared/widgets/primary_text_field.dart';
import 'package:meenakshitrading/shared/widgets/shrink_widget.dart';

import '../../../shared/widgets/primary_button.dart';
import '../../domain/providers/product_providers.dart';
import '../models/retailer_data.dart';

class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({super.key});

  @override
  ConsumerState<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends ConsumerState<CheckoutPage> {
  final remarkController = TextEditingController();

  @override
  void dispose() {
    remarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: "Checkout",
            onBackPressed: () {
              GoRouter.of(context).pop();
            },
            actionsList: [],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Order Summary",
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.colorPrimary,
                    ),
                  ),
                  8.hGap(),
                  Consumer(
                    builder: (context, ref, _) {
                      final cart = ref.watch(cartProvider);

                      return CustomContainer(
                        child: Column(
                          children: [
                            _summaryRow(
                              "Original Price",
                              cart.items.totalOriginal
                                  .toString()
                                  .formatCurrency(),
                            ),
                            _summaryRow(
                              "You Save",
                              cart.items.totalSavings
                                  .toString()
                                  .formatCurrency(),
                              isBold: true,
                            ),
                            _summaryRow(
                              "Avg. Discount",
                              "${cart.items.avgDiscountPercent.toStringAsFixed(1)}%",
                            ),
                            _summaryRow("Tax", "₹0"),
                            Divider(color: AppColors.grey300),
                            _summaryRow(
                              "Final Total",
                              // cart.totalAmount.toString().formatCurrency(),
                              cart.items.totalDiscounted
                                  .toString()
                                  .formatCurrency(),
                              isBold: true,
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  20.hGap(),
                  if (secureStorage.getUserType() == "retailer")
                    _buildChooseAddressViewForRetailer()
                  else
                    _buildChooseDeliveryAddress(),
                  16.hGap(),
                  PrimaryTextField(
                    label: "Remark",
                    controller: remarkController,
                    maxLines: 3,
                    inputType: TextInputType.multiline,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Consumer(
        builder: (_, WidgetRef ref, __) {
          return PrimaryButton(
            btnText: "Place Order",
            isLoading: ref.watch(createOrderProvider).isLoading,
            onPressed: () {
              ref
                  .read(createOrderProvider)
                  .placeOrder(
                    context,
                    remarks: remarkController.text,
                    paymentMethod: "COD",
                  );
            },
          );
        },
      ),
    );
  }

  /// Choose Delivery Address Section
  Widget _buildChooseAddressViewForRetailer() {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final notifier = ref.watch(myAddressProvider);

        return CustomContainer(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Choose Delivery Address",
                style: AppTextStyles.labelLarge.copyWith(
                  color: AppColors.colorPrimary,
                ),
              ),
              12.hGap(),
              if (notifier.isLoadingAddresses)
                Center(child: CircularProgressIndicator())
              else if (notifier.addresses.isEmpty)
                Text("No address found")
              else
                Column(
                  children: List.generate(notifier.addresses.length, (index) {
                    final address = notifier.addresses[index];
                    final isSelected =
                        ref
                            .watch(checkoutProvider)
                            .selectedAddress
                            ?.addressId ==
                        address.addressId;

                    return GestureDetector(
                      onTap: () {
                        ref.read(checkoutProvider).selectAddress(address);
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: isSelected
                                ? AppColors.colorSecondary
                                : AppColors.grey300,
                            child: Icon(Icons.location_on),
                          ),
                          8.wGap(),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  address.fullName,
                                  style: AppTextStyles.labelMedium,
                                ),
                                Text(
                                  address.contactNumber ?? "",
                                  style: AppTextStyles.bodySmall,
                                ),
                                4.hGap(),
                                Text(
                                  address.address ?? "",
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: AppColors.grey600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              12.hGap(),
              ShrinkWidget(
                onPressed: () {
                  GoRouter.of(context).pushNamed(RoutesConstant.addAddress);
                },
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.colorSecondary,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(2),
                      child: const Icon(
                        Icons.add_rounded,
                        color: AppColors.white,
                        size: 20,
                      ),
                    ),
                    8.wGap(),
                    Text(
                      "Add New Delivery Address",
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.colorPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChooseDeliveryAddress() {
    return Consumer(
      builder: (_, ref, __) {
        final checkout = ref.watch(checkoutProvider);

        return CustomContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Select Retailer", style: AppTextStyles.labelLarge),
              8.hGap(),
              DropdownButton<RetailerData>(
                isExpanded: true,
                value: checkout.selectedRetailer,
                hint: Text(
                  "Choose retailer",
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                items: checkout.retailers
                    .map(
                      (r) => DropdownMenuItem(
                        value: r,
                        child: Text(
                          r.businessName ?? r.contactPerson ?? "",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    ref.read(checkoutProvider).selectRetailer(val);
                  }
                },
              ),
              16.hGap(),
              Consumer(
                builder: (_, WidgetRef ref, __) {
                  final checkout = ref.watch(checkoutProvider);

                  return CustomContainer(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Choose Delivery Address",
                          style: AppTextStyles.labelLarge.copyWith(
                            color: AppColors.colorPrimary,
                          ),
                        ),
                        12.hGap(),
                        if (checkout.isLoadingAddresses)
                          Center(child: CircularProgressIndicator())
                        else if (checkout.addresses.isEmpty)
                          Text(
                            checkout.selectedRetailer != null
                                ? "No address found"
                                : "Select retailer to load the addresses",
                          )
                        else
                          Column(
                            children: List.generate(checkout.addresses.length, (
                              index,
                            ) {
                              final address = checkout.addresses[index];
                              final isSelected =
                                  checkout.selectedAddress?.addressId ==
                                  address.addressId;

                              return GestureDetector(
                                onTap: () {
                                  ref
                                      .read(checkoutProvider)
                                      .selectAddress(address);
                                },
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: isSelected
                                          ? AppColors.colorSecondary
                                          : AppColors.grey300,
                                      child: Icon(Icons.location_on),
                                    ),
                                    8.wGap(),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            address.fullName,
                                            style: AppTextStyles.labelMedium,
                                          ),
                                          Text(
                                            address.contactNumber ?? "",
                                            style: AppTextStyles.bodySmall,
                                          ),
                                          4.hGap(),
                                          Text(
                                            address.address ?? "",
                                            style: AppTextStyles.bodySmall
                                                .copyWith(
                                                  color: AppColors.grey600,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ),
                        12.hGap(),
                        if (checkout.selectedRetailer != null)
                          ShrinkWidget(
                            onPressed: () async {
                              await GoRouter.of(context).pushNamed(
                                RoutesConstant.addAddress,
                                extra: checkout.selectedRetailer?.clientId,
                              );
                              ref
                                  .read(checkoutProvider)
                                  .loadAddresses(
                                    checkout.selectedRetailer!.clientId!,
                                  );
                            },
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.colorSecondary,
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(2),
                                  child: const Icon(
                                    Icons.add_rounded,
                                    color: AppColors.white,
                                    size: 20,
                                  ),
                                ),
                                8.wGap(),
                                Text(
                                  "Add New Delivery Address",
                                  style: AppTextStyles.labelMedium.copyWith(
                                    color: AppColors.colorPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  /// Reusable summary row
  Widget _summaryRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isBold
                ? AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.bold)
                : AppTextStyles.bodySmall,
          ),
          Text(
            value,
            style: isBold
                ? AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.bold)
                : AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}
