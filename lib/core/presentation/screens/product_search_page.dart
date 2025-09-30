import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/presentation/models/category_ui_model.dart';
import 'package:meenakshitrading/core/presentation/models/product_data.dart';
import 'package:meenakshitrading/core/presentation/widgets/stock_status_badge.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/shared/theme/app_assets.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
import 'package:meenakshitrading/shared/widgets/custom_container.dart';
import 'package:meenakshitrading/shared/widgets/custom_local_image_view.dart';
import 'package:meenakshitrading/shared/widgets/primary_text_field.dart';
import 'package:meenakshitrading/shared/widgets/shrink_widget.dart';

import '../../../shared/utility/price_util.dart';
import '../../../shared/widgets/custom_image_view.dart';
import '../../../shared/widgets/infinite_scroll_controller.dart';
import '../../domain/providers/product_providers.dart';

class ProductSearchPage extends ConsumerStatefulWidget {
  final CategoryUIModel? categoryData;
  const ProductSearchPage({super.key, required this.categoryData});

  @override
  ConsumerState<ProductSearchPage> createState() => _ProductSearchPageState();
}

class _ProductSearchPageState extends ConsumerState<ProductSearchPage> {
  late final TextEditingController _searchController;
  late final InfiniteScrollController _scrollController;
  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController();

    _scrollController = InfiniteScrollController(
      onLoadMore: (page) {
        ref.read(productSearchProvider).loadMore();
      },
    );

    // read notifier and init with categoryId
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300)).then((_) {
        ref
            .read(productSearchProvider)
            .init(initialCategoryId: widget.categoryData?.id);
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: widget.categoryData?.name ?? "Products",
            onBackPressed: () => GoRouter.of(context).pop(),
            actionsList: const [],
          ),

          /// Search Field
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Hero(
                    tag: "search_view",
                    child: PrimaryTextField(
                      controller: _searchController,
                      hintText: "Search",
                      hasBorder: false,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: CustomLocalImageView(
                          assetName: AppAssets.searchIcon,
                          width: null,
                          height: null,
                        ),
                      ),
                      onChanged: (v) =>
                          ref.read(productSearchProvider).onQueryChanged(v),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                CustomContainer(
                  horizontalPadding: 0,
                  verticalPadding: 0,
                  height: 42,
                  width: 42,
                  radius: 8,
                  boxShadows: const [],
                  color: AppColors.colorPrimary,
                  onClick: () {
                    GoRouter.of(context).pushNamed(RoutesConstant.filter);
                  },
                  child: Center(
                    child: CustomLocalImageView(
                      assetName: AppAssets.filterIcon,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// Brand chips (horizontal) - quick filter
          Consumer(
            builder: (_, WidgetRef ref, __) {
              final notifier = ref.watch(productSearchProvider);
              return SizedBox(
                height: 40,
                child: notifier.brands.isEmpty
                    ? ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 4,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemBuilder: (_, __) => Container(
                          margin: const EdgeInsets.only(right: 8),
                          width: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      )
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemBuilder: (_, index) {
                          final b = notifier.brands[index];
                          return CustomContainer(
                            onClick: () => ref
                                .read(productSearchProvider)
                                .toggleBrand(b.value),
                            color: b.selected ? AppColors.colorPrimary : null,
                            radius: 20,
                            child: Text(
                              b.label,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: b.selected
                                    ? AppColors.white
                                    : AppColors.grey800,
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemCount: notifier.brands.length,
                      ),
              );
            },
          ),
          Consumer(
            builder: (_, WidgetRef ref, __) {
              final notifier = ref.watch(productSearchProvider);

              return Expanded(
                child: (notifier.isLoading)
                    ?
                      // skeleton loader list
                      const ProductSearchSkeletonLoader()
                    : (notifier.products.isEmpty)
                    ?
                      // empty state
                      SingleChildScrollView(
                        padding: EdgeInsets.only(top: context.height() * .2),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomLocalImageView(
                                assetName: AppAssets.noData,
                                width: context.isTablet() ? 150 : 100,
                                height: context.isTablet() ? 150 : 100,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                "No products found",
                                style: AppTextStyles.bodyLarge,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "Try changing your search or filters",
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.grey600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _buildListView(
                        notifier.products,
                        showLoader: notifier.isLoadingMore,
                      ),
              );
            },
          ),
        ],
      ),
    );
  }

  _buildListView(List<ProductData> products, {bool showLoader = false}) {
    return ListView.separated(
      shrinkWrap: true,
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: products.length + (showLoader ? 1 : 0),
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, index) {
        if (showLoader && index == products.length) {
          return const ProductSearchSkeletonLoader(count: 2);
        }
        final product = products[index];

        final priceInfo = PriceUtils.calculatePrice(
          product.price,
          product.discountPercentage,
        );
        return CustomContainer(
          onClick: () {
            GoRouter.of(context).pushNamed(
              RoutesConstant.productDetail,
              pathParameters: {'id': '${product.productId}'},
              extra: product,
            );
          },
          child: Row(
            children: [
              CustomImageView(
                height: 60,
                width: 60,
                url: product.getFirstImageUrl,
                cornerRadius: 8,
                applyOverlay: true,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title ?? '',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (priceInfo.discountedPrice != null) ...[
                          Text(
                            priceInfo.discountedPrice
                                .toString()
                                .formatCurrency(),
                            style: AppTextStyles.titleSmall.copyWith(
                              color: context.primaryColor(),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              priceInfo.originalPrice
                                  .toString()
                                  .formatCurrency(),
                              style: AppTextStyles.bodySmall.copyWith(
                                decoration: TextDecoration.lineThrough,
                                color: AppColors.grey500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ] else ...[
                          Text(
                            priceInfo.originalPrice.toString().formatCurrency(),
                            style: AppTextStyles.titleSmall.copyWith(
                              color: context.primaryColor(),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    if (product.stockStatus != null)
                      StockStatusBadge(stockStatus: product.stockStatus),
                  ],
                ),
              ),
              ShrinkWidget(
                onPressed: () {
                  ref.read(cartProvider).addProductToCart(context, product);
                },
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.colorSecondary,
                  child: const Icon(
                    Icons.add,
                    size: 16,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ProductSearchSkeletonLoader extends StatelessWidget {
  final int count;
  const ProductSearchSkeletonLoader({super.key, this.count = 8});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: count,
      padding: (count == 2) ? EdgeInsets.zero : const EdgeInsets.all(16),
      itemBuilder: (_, __) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: CustomContainer(
            child: Row(
              children: [
                Container(width: 60, height: 60, color: Colors.grey.shade300),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 12, color: Colors.grey.shade300),
                      const SizedBox(height: 6),
                      Container(
                        height: 12,
                        width: 100,
                        color: Colors.grey.shade300,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(width: 32, height: 32, color: Colors.grey.shade300),
              ],
            ),
          ),
        );
      },
    );
  }
}
