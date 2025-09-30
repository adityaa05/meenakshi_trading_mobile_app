import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/core/presentation/widgets/category_grid_card.dart';

import '../../domain/providers/product_providers.dart';
import 'category_grid_skeleton.dart';

class DashboardCategoryGrid extends ConsumerWidget {
  const DashboardCategoryGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoryProvider);

    return categoriesAsync.when(
      data: (pagination) {
        final categories = ref
            .read(categoryProvider.notifier)
            .dashboardCategories();

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          padding: EdgeInsets.zero,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) =>
              CategoryGridCard(category: categories[index]),
        );
      },
      onLoadingMore: (items) => _buildSkeletonLoader(),
      loading: () => _buildSkeletonLoader(),
      error: (err, stack) =>
          const Center(child: Text("Failed to load categories")),
    );
  }

  _buildSkeletonLoader() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) => const CategoryGridSkeleton(),
    );
  }
}
