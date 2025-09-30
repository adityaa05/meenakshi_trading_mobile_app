import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/repositories/product_repository.dart';
import 'package:meenakshitrading/core/presentation/models/cart_item_data.dart';
import 'package:meenakshitrading/shared/utility/ui_utils.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import '../../../shared/utility/base_notifier.dart';
import '../../../shared/utility/price_util.dart';
import '../models/product_data.dart';

final orderSummaryExpandedState = StateProvider.autoDispose<bool>((ref) {
  return false;
});

extension CartSummaryExt on List<CartItemData> {
  double get totalOriginal => fold(0, (sum, e) {
    final info = PriceUtils.calculatePrice(
      e.currentPrice,
      e.discountPercentage,
    );
    return sum + ((info.originalPrice ?? 0) * (e.quantity ?? 1));
  });

  double get totalDiscounted => fold(0, (sum, e) {
    final info = PriceUtils.calculatePrice(
      e.currentPrice,
      e.discountPercentage,
    );
    final price = (info.discountedPrice ?? info.originalPrice ?? 0);
    return sum + (price * (e.quantity ?? 1));
  });

  double get totalSavings => totalOriginal - totalDiscounted;

  double get avgDiscountPercent {
    if (isEmpty || totalOriginal == 0) return 0;
    return (totalSavings / totalOriginal) * 100;
  }
}

class CartNotifier extends BaseNotifier {
  final ProductRepository _repository;
  CartNotifier(this._repository) {
    getCartItems();
  }
  List<CartItemData> _items = [];

  List<CartItemData> get items => List.unmodifiable(_items);

  num _totalAmount = 0.0;
  num get totalAmount => _totalAmount;

  int _totalItems = 0;
  int get totalItems => _totalItems;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Future<void> addProductToCart(
  //   BuildContext context,
  //   ProductData product, {
  //   int? quantity,
  // }) async {
  //   final index = _items.indexWhere((e) => e.productId == product.productId);

  //   if (index != -1) {
  //     showToast("Item already in the cart");
  //     // product already exists, just increase qty
  //     // _items[index] = _items[index].copyWith(
  //     // quantity: _items[index].quantity + quantity,
  //     // );
  //   } else {
  //     // Normalize quantities
  //     final minQty = product.minQuantity ?? 1;
  //     final maxQty = product.maxQuantity ?? 1; // fallback if not provided
  //     final qtyToAdd = (minQty).clamp(minQty, maxQty);

  //     // showToast("Added $quantity x ${product.title ?? 'item'} to cart");
  //     showLoaderDialog(context, "Adding Item...");
  //     final result = await _repository.addToCart(
  //       payload: {
  //         'product_id': product.productId,
  //         'quantity': quantity ?? qtyToAdd,
  //       },
  //     );
  //     if (context.mounted) {
  //       GoRouter.of(context).pop();
  //     }
  //     if (result) {
  //       getCartItems();
  //     }
  //   }
  //   notifyListeners();
  // }

  //V2
  Future addProductToCart(
    BuildContext context,
    ProductData product, {
    int? quantity,
  }) async {
    final index = _items.indexWhere((e) => e.productId == product.productId);
    final minQty = product.minQuantity ?? 1;
    final maxQty = product.maxQuantity ?? 1;
    final availableQty = product.availableQuantity ?? maxQty; // fallback
    final qtyToAdd = quantity ?? minQty;

    if (index != -1) {
      if (quantity == null) {
        showToast("Item already added in the cart");
        return;
      }
      // Already in cart → update qty
      final existingItem = _items[index];

      await updateQuantity(context, existingItem.cartItemId, qtyToAdd);
    } else {
      // Not in cart → add new
      if (qtyToAdd < minQty) {
        showToast("This product requires at least $minQty units");
        return;
      }
      if (qtyToAdd > maxQty) {
        showToast("You can order a maximum of $maxQty units per order.");
        return;
      }
      debugLog("QTY $availableQty");
      debugLog("Product QTY ${product.availableQuantity}");
      if (qtyToAdd > availableQty && qtyToAdd != availableQty) {
        showToast("Only $availableQty items available in stock");
        return;
      }

      showLoaderDialog(context, "Adding Item...");
      final result = await _repository.addToCart(
        payload: {'product_id': product.productId, 'quantity': qtyToAdd},
      );
      if (context.mounted) GoRouter.of(context).pop();
      if (result) getCartItems();
      return true;
    }

    notifyListeners();
  }

  getCartItems() async {
    _isLoading = true;
    notifyListeners();
    final response = await _repository.getCartList();
    _items = response.cartItems ?? [];
    _totalAmount = response.totalAmount ?? 0.0;
    _totalItems = response.totalItems ?? 0;
    _isLoading = false;
    notifyListeners();
  }

  clearCartItem() async {
    for (var element in items) {
      await _repository.deleteCartItem(cartItemId: element.cartItemId);
    }
    getCartItems();
  }

  Future<void> updateQuantity(
    BuildContext context,
    int? cartItemId,
    int quantity,
  ) async {
    final index = _items.indexWhere((e) => e.cartItemId == cartItemId);
    if (index == -1) return;

    final item = _items[index];
    final minQty = item.minQuantity ?? 1;
    final maxQty = item.maxQuantity ?? 1;
    final availableQty = item.availableQuantity ?? 0;

    // Enforce rules
    if (quantity < minQty) {
      showToast("This product requires at least $minQty units.");
      return;
    }
    if (quantity > maxQty) {
      showToast("You can order a maximum of $maxQty units per order.");
      return;
    }
    if (quantity > availableQty) {
      showToast("Only $availableQty items available in stock");
      return;
    }

    if (quantity == 0) {
      removeItem(context, cartItemId);
      return;
    }

    showLoaderDialog(context, "Updating...");
    final result = await _repository.updateCartItem(
      payload: {'quantity': quantity},
      cartItemId: cartItemId,
    );
    if (context.mounted) {
      GoRouter.of(context).pop();
    }
    if (result) {
      getCartItems();
    }
  }

  // Future<void> updateQuantity(
  //   BuildContext context,
  //   int? cartItemId,
  //   int quantity,
  // ) async {
  //   final index = _items.indexWhere((e) => e.cartItemId == cartItemId);
  //   if (index != -1) {
  //     final availableQty = items[index].availableQuantity ?? 0;
  //     if (quantity > availableQty) {
  //       showToast("Maximum quantity has been reached");
  //       return;
  //     }
  //     if (quantity == 0) {
  //       removeItem(context, cartItemId);
  //       return;
  //     }
  //   }

  //   showLoaderDialog(context, "Updating...");
  //   final result = await _repository.updateCartItem(
  //     payload: {'quantity': quantity},
  //     cartItemId: cartItemId,
  //   );
  //   if (context.mounted) {
  //     GoRouter.of(context).pop();
  //   }
  //   if (result) {
  //     getCartItems();
  //   }
  // }

  Future<void> removeItem(BuildContext context, int? cartItemId) async {
    showLoaderDialog(context, "Deleting...");
    final result = await _repository.deleteCartItem(cartItemId: cartItemId);
    if (context.mounted) {
      GoRouter.of(context).pop();
    }
    if (result) {
      _items.removeWhere((e) => e.cartItemId == cartItemId);
      notifyListeners();
    }
  }

  Map<String, dynamic> toOrderPayload({
    required int clientId,
    required int shippingAddressId,
    String remarks = "",
    String paymentMethod = "COD",
  }) {
    return {
      "client_id": clientId,
      "shipping_address_id": shippingAddressId,
      "items": _items
          .map((e) => {"product_id": e.productId, "quantity": e.quantity})
          .toList(),
      "remarks": remarks,
      "payment_method": paymentMethod,
    };
  }
}
