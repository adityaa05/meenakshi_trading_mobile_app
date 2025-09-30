import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/core/presentation/widgets/category_grid_card.dart';
import 'package:meenakshitrading/shared/widgets/empty_view.dart';

import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/infinite_scroll_controller.dart'; // <-- your controller
import '../../domain/providers/product_providers.dart';
import '../models/category_ui_model.dart';
import '../widgets/category_grid_skeleton.dart';

class CategoryPage extends ConsumerStatefulWidget {
  const CategoryPage({super.key});

  @override
  ConsumerState<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends ConsumerState<CategoryPage> {
  late InfiniteScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = InfiniteScrollController(
      onLoadMore: (page) {
        final notifier = ref.read(categoryProvider.notifier);
        if (notifier.hasMore) {
          notifier.fetchCategories(isLoadMore: true);
          _scrollController.incrementPage();
        }
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(categoryProvider);

    return Column(
      children: [
        CustomAppBar(title: "Category"),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              await ref.read(categoryProvider.notifier).fetchCategories();
              _scrollController.reset();
            },
            child: state.when(
              data: (categories) {
                if (categories.isEmpty) return const EmptyView();
                return _buildGrid(categories, showLoader: false);
              },
              onLoadingMore: (categories) =>
                  _buildGrid(categories, showLoader: true),
              loading: () => _buildSkeleton(),
              error: (err, stack) =>
                  const Center(child: Text("Failed to load categories")),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGrid(
    List<CategoryUIModel> categories, {
    bool showLoader = false,
  }) {
    return GridView.builder(
      controller: _scrollController,
      itemCount: categories.length + (showLoader ? 1 : 0),
      padding: const EdgeInsets.all(12),
      physics: const AlwaysScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        if (showLoader && index == categories.length) {
          return const Center(child: CircularProgressIndicator());
        }

        final category = categories[index];
        return CategoryGridCard(category: category);
      },
    );
  }

  Widget _buildSkeleton() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 15,
      padding: const EdgeInsets.all(12),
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
