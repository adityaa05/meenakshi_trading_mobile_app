import 'dart:async';
import 'package:meenakshitrading/core/presentation/models/material_data.dart';
import 'package:meenakshitrading/core/presentation/models/sub_category_data.dart';
import 'package:meenakshitrading/shared/utility/base_notifier.dart';

import '../../domain/repositories/product_repository.dart';
import '../../presentation/models/product_data.dart';
import '../../presentation/models/category_data.dart';
import '../../presentation/models/brand_data.dart';
import '../models/filter_option.dart';

class ProductSearchNotifier extends BaseNotifier {
  final ProductRepository repository;

  ProductSearchNotifier(this.repository);

  // UI state
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  List<ProductData> _products = [];
  List<ProductData> get products => _products;

  String _query = '';
  String get query => _query;

  // Filters
  List<FilterOption<CategoryData>> categories = [];
  List<FilterOption<SubCategoryData>> subCategories = [];
  List<FilterOption<BrandData>> brands = [];
  List<FilterOption<MaterialData>> materials = [];
  List<FilterOption<String>> stockStatus = [];
  FilterOption<int> premiumOption = const FilterOption<int>(
    value: 0,
    label: 'Standard',
    selected: true,
  );

  // Debouncer
  Timer? _debounce;

  // Pagination
  int _page = 1;
  bool _hasMore = true;
  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  // Initialization
  Future<void> init({int? initialCategoryId}) async {
    await Future.wait([_loadCategories(), _loadBrands(), _loadMaterials()]);
    stockStatus = [
      const FilterOption<String>(value: 'In Stock', label: 'In Stock'),
      const FilterOption<String>(value: 'Out of Stock', label: 'Out of Stock'),
    ];

    notifyListeners();

    if (initialCategoryId != null) {
      setSelectedCategoriesByIds([initialCategoryId]);
    }

    await searchProducts();
  }

  Future<void> _loadCategories() async {
    final list = await repository.getAllCategories(limit: 50);
    categories = list.items
        .map((c) => FilterOption<CategoryData>(value: c, label: c.name ?? ''))
        .toList();

    for (var category in categories) {
      if (category.value.categoryId != null) {
        final subList = await repository.getSubCategories(
          categoryId: category.value.categoryId!,
        );
        final subFilter = subList
            .map(
              (c) =>
                  FilterOption<SubCategoryData>(value: c, label: c.name ?? ''),
            )
            .toList();
        subCategories.addAll(subFilter);
      }
    }
  }

  Future<void> _loadBrands() async {
    final list = await repository.getAllBrands();
    brands = list
        .map((b) => FilterOption<BrandData>(value: b, label: b.name ?? ''))
        .toList();
  }

  Future<void> _loadMaterials() async {
    final list = await repository.getAllMaterials();
    materials = list
        .map((m) => FilterOption<MaterialData>(value: m, label: m.name ?? ''))
        .toList();
  }

  /// Called by UI when search text changes
  void onQueryChanged(String value) {
    _query = value;
    _page = 1;
    _hasMore = true;

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      searchProducts();
    });
  }

  void toggleBrand(BrandData b) {
    brands = brands
        .map(
          (o) => o.value.brandId == b.brandId
              ? o.copyWith(selected: !o.selected)
              : o,
        )
        .toList();
    applyFilters();
  }

  void applyFilters() {
    _page = 1;
    _hasMore = true;
    searchProducts();
  }

  void resetFilters() {
    categories = categories.map((o) => o.copyWith(selected: false)).toList();
    subCategories = subCategories
        .map((o) => o.copyWith(selected: false))
        .toList();
    brands = brands.map((o) => o.copyWith(selected: false)).toList();
    materials = materials.map((o) => o.copyWith(selected: false)).toList();
    stockStatus = stockStatus.map((o) => o.copyWith(selected: false)).toList();
    premiumOption = const FilterOption<int>(
      value: 0,
      label: 'Standard',
      selected: true,
    );
    notifyListeners();
    applyFilters();
  }

  Map<String, dynamic> _buildQueryParams() {
    final params = <String, dynamic>{};

    if (_query.trim().isNotEmpty) {
      params['search'] = _query.trim();
    }

    final selectedCategoryIds = categories
        .where((c) => c.selected)
        .map((c) => c.value.categoryId)
        .whereType<int>()
        .toList();
    if (selectedCategoryIds.isNotEmpty) {
      params['category_id'] = selectedCategoryIds.join(",");
    }

    final selectedSubCategoryIds = subCategories
        .where((c) => c.selected)
        .map((c) => c.value.fkCategoryId)
        .whereType<int>()
        .toList();
    if (selectedSubCategoryIds.isNotEmpty) {
      params['sub_category_id'] = selectedSubCategoryIds.join(",");
    }

    final selectedBrandIds = brands
        .where((b) => b.selected)
        .map((b) => b.value.brandId)
        .whereType<int>()
        .toList();
    if (selectedBrandIds.isNotEmpty) {
      params['brand_id'] = selectedBrandIds.join(",");
    }

    final selectedMaterialIds = materials
        .where((m) => m.selected)
        .map((m) => m.value.materialId)
        .whereType<int>()
        .toList();
    if (selectedMaterialIds.isNotEmpty) {
      params['material_id'] = selectedMaterialIds.join(",");
    }

    final selectedStock = stockStatus
        .where((s) => s.selected)
        .map((s) => s.value)
        .toList();
    if (selectedStock.isNotEmpty) {
      params['stock_status'] = selectedStock.first;
    }

    params['premium_product'] = (premiumOption.value == 0) ? "No" : "Yes";

    params['page'] = _page;
    params['limit'] = 10;
    return params;
  }

  Future<void> searchProducts({bool loadMore = false}) async {
    if (loadMore && (!_hasMore || _isLoadingMore)) return;

    if (!loadMore) {
      _isLoading = true;
      _products = [];
      notifyListeners();
    } else {
      _isLoadingMore = true;
      notifyListeners();
    }

    try {
      final queryParams = _buildQueryParams();
      final result = await repository.getAllProducts(queryParams: queryParams);

      if (loadMore) {
        _products.addAll(result.items);
      } else {
        _products = result.items;
      }
      _page = result.page;

      _hasMore = _page < result.totalPages;
    } catch (e) {
      if (!loadMore) _products = [];
    } finally {
      _isLoading = false;
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> loadMore() async {
    if (!_hasMore || _isLoadingMore) return;
    _page++;
    await searchProducts(loadMore: true);
  }

  // Bulk setters
  void setSelectedCategoriesByIds(List<int> ids) {
    categories = categories
        .map((o) => o.copyWith(selected: ids.contains(o.value.categoryId)))
        .toList();
    notifyListeners();
  }

  void setSubSelectedCategoriesByIds(List<int> ids) {
    subCategories = subCategories
        .map((o) => o.copyWith(selected: ids.contains(o.value.fkCategoryId)))
        .toList();
    notifyListeners();
  }

  void setSelectedBrandsByIds(List<int> ids) {
    brands = brands
        .map((o) => o.copyWith(selected: ids.contains(o.value.brandId)))
        .toList();
    notifyListeners();
  }

  void setSelectedMaterialByIds(List<int> ids) {
    materials = materials
        .map((o) => o.copyWith(selected: ids.contains(o.value.materialId)))
        .toList();
    notifyListeners();
  }

  void setSelectedStockStatus(List<String> statuses) {
    stockStatus = stockStatus
        .map((o) => o.copyWith(selected: statuses.contains(o.value)))
        .toList();
    notifyListeners();
  }

  void setPremium(FilterOption<int> premium) {
    premiumOption = premium;
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
