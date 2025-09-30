import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/core/domain/repositories/product_repository.dart';

import '../../../shared/utility/base_notifier.dart';
import '../models/product_data.dart';

class HomeNotifier extends BaseNotifier {
  final ProductRepository _repository;

  AsyncValue<List<ProductData>> bestSellingProducts =
      const AsyncValue.loading();
  AsyncValue<List<ProductData>> featuredProducts = const AsyncValue.loading();

  HomeNotifier(this._repository) {
    fetchBestSellingProducts();
    fetchFeaturedProducts();
  }

  Future<void> fetchBestSellingProducts() async {
    final products = await _repository.getBestSellingProducts();
    bestSellingProducts = AsyncValue.data(products);
    if (products.isEmpty) {
      bestSellingProducts = AsyncValue.error(
        "No products found",
        StackTrace.empty,
      );
    }
    notifyListeners();
  }

  Future<void> fetchFeaturedProducts() async {
    final products = await _repository.getFeaturedProducts();
    featuredProducts = AsyncValue.data(products);
    if (products.isEmpty) {
      featuredProducts = AsyncValue.error(
        "No products found",
        StackTrace.empty,
      );
    }
    notifyListeners();
  }
}
