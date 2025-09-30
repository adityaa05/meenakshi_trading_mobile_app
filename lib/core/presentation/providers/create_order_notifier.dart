import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/providers/product_providers.dart';
import 'package:meenakshitrading/services/secure_storage_service.dart';
import 'package:meenakshitrading/shared/utility/base_notifier.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/utility/bottom_sheet_utils.dart';
import '../../../shared/utility/ui_utils.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/order_data/order_data.dart';

class CreateOrderNotifier extends BaseNotifier {
  final ProductRepository _repo;
  final Ref _ref;

  bool isLoading = false;
  OrderData? order;

  CreateOrderNotifier(this._repo, this._ref);

  Future<void> placeOrder(
    BuildContext context, {
    String remarks = "",
    String paymentMethod = "COD",
  }) async {
    final checkout = _ref.read(checkoutProvider);

    final clientId = secureStorage.getUserType() == "retailer"
        ? secureStorage.getRetailerId()
        : checkout.selectedRetailer?.clientId;

    if (clientId == null) {
      showToast("Please select retailer");
      return;
    }

    if (checkout.selectedAddress == null) {
      showToast("Please select delivery address");
      return;
    }

    isLoading = true;
    notifyListeners();

    showLoaderDialog(context, "Placing order...");

    final payload = _ref
        .read(cartProvider)
        .toOrderPayload(
          clientId: clientId,
          shippingAddressId: checkout.selectedAddress!.addressId!,
          remarks: remarks,
          paymentMethod: paymentMethod,
        );

    final res = await _repo.createOrder(payload: payload);
    order = res;

    if (!context.mounted) return;
    GoRouter.of(context).pop(); // close loader

    // ✅ clear cart on success
    if (order != null) {
      _ref.read(cartProvider).clearCartItem();
      _ref.invalidate(orderProvider);
      _ref.invalidate(notificationProvider);
      if (!context.mounted) return;
      BottomModalSheet.customChild(
        context,
        _orderSuccessWidget(context),
        isCancelable: false,
      );
    }
    isLoading = false;
    notifyListeners();
  }

  Widget _orderSuccessWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: AppColors.successColor,
            size: 64,
          ),
          12.hGap(),
          Text(
            "Order Placed Successfully!",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          24.hGap(),
          PrimaryButton(
            btnText: "Dashboard",
            onPressed: () {
              _ref.read(dashboardProvider).setPage(0);
              GoRouter.of(context).pop();
              GoRouter.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
