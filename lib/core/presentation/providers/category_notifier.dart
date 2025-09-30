import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/core/domain/repositories/product_repository.dart';

import '../../../shared/domain/models/pagination_state.dart';
import '../models/category_ui_model.dart';

class CategoryNotifier
    extends StateNotifier<PaginationState<List<CategoryUIModel>>> {
  final ProductRepository repository;
  final _random = Random();

  int _currentPage = 1;
  int _totalPages = 1;

  CategoryNotifier(this.repository) : super(const PaginationState.loading()) {
    fetchCategories();
  }

  static const _lightColors = [
    Color(0xFFDCFAF8),
    Color(0xFFFFEDE8),
    Color(0xFFF3FDE6),
    Color(0xFFFFF0D3),
    Color(0xFFE9E6FD),
    Color(0xFFE4F7E6),
    Color(0xFFFFF5F7), // blush pink
    Color(0xFFE8F4FF), // baby blue
    Color(0xFFFFF9E6), // butter cream
    Color(0xFFEFFAF0), // icy mint
    Color(0xFFFDE8FF), // soft lilac
    Color(0xFFE6FFF8), // aqua mist
    Color(0xFFFFF3E8), // apricot wash
    Color(0xFFE8FFF0), // light jade
  ];

  Future<void> fetchCategories({bool isLoadMore = false}) async {
    if (isLoadMore) {
      final existing = state.maybeWhen(
        data: (d) => d,
        onLoadingMore: (d) => d,
        orElse: () => <CategoryUIModel>[],
      );
      state = PaginationState.onLoadingMore(existing);
      _currentPage++;
    } else {
      _currentPage = 1;
      state = const PaginationState.loading();
    }

    try {
      final response = await repository.getAllCategories(
        page: _currentPage,
        limit: 30,
      );

      _totalPages = response.totalPages;

      final uiModels = response.items.map((c) {
        final color = _lightColors[_random.nextInt(_lightColors.length)];
        return CategoryUIModel(
          id: c.categoryId,
          name: c.name ?? "",
          color: color,
          imageUrl: c.getCategoryImage,
        );
      }).toList();

      if (isLoadMore) {
        final existing = state.maybeWhen(
          data: (d) => d,
          onLoadingMore: (d) => d,
          orElse: () => <CategoryUIModel>[],
        );
        state = PaginationState.data([...existing, ...uiModels]);
      } else {
        state = PaginationState.data(uiModels);
      }
    } catch (e, st) {
      state = PaginationState.error(e, st);
    }
  }

  bool get hasMore => _currentPage < _totalPages;

  /// For dashboard — only 5 + "All Categories"
  List<CategoryUIModel> dashboardCategories() {
    final existing = state.maybeWhen(
      data: (d) => d,
      onLoadingMore: (d) => d,
      orElse: () => <CategoryUIModel>[],
    );
    return [
      ...existing.take(5),
      CategoryUIModel(
        id: -1,
        name: "All Categories",
        color: const Color(0xFFE4F7E6),
        imageUrl: "assets/icons/ic_category.svg",
      ),
    ];
  }

  // List<CategoryUIModel> allCategories() => state.value ?? [];
}
