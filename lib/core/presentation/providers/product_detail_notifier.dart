import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/utility/ui_utils.dart';
import '../../domain/repositories/product_repository.dart';
import '../../presentation/models/product_data.dart';

class ProductDetailNotifier extends StateNotifier<AsyncValue<ProductData>> {
  final ProductRepository _repo;

  ProductDetailNotifier(this._repo) : super(const AsyncValue.loading());

  Future<void> loadProductDetail(
    BuildContext context, {
    ProductData? fallbackProduct,
    int? productId,
  }) async {
    // Case 1: No product object and no productId → navigate back
    if (fallbackProduct == null && productId == null) {
      showToast("No product information found");
      if (context.mounted) GoRouter.of(context).pop();
      return;
    }

    // Case 3: Fetch from API if productId exists
    if (productId != null) {
      state = const AsyncValue.loading();
      final detail = await _repo.getProductDetail(productId: productId);
      if (detail == null) {
        // Case 2: Use fallbackProduct (from navigation)
        if (fallbackProduct != null) {
          // Normalize images if needed
          state = AsyncValue.data(fallbackProduct);
        } else {
          showToast("Product not found");
          if (context.mounted) GoRouter.of(context).pop();
        }
      } else {
        state = AsyncValue.data(detail);
      }
    }
  }
}
