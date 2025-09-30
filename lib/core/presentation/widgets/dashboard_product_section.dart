import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/providers/product_providers.dart';
import 'package:meenakshitrading/core/presentation/widgets/stock_status_badge.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../../../main/routes_constant.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/utility/price_util.dart';
import '../../../shared/widgets/custom_container.dart';
import '../../../shared/widgets/custom_image_view.dart';
import '../../../shared/widgets/shrink_widget.dart';
import '../models/product_data.dart';

class DashboardProductSection extends ConsumerWidget {
  final String title;
  final AsyncValue<List<ProductData>> products;

  const DashboardProductSection({
    super.key,
    required this.title,
    required this.products,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return products.when(
      data: (list) => _ProductListView(title: title, products: list),
      loading: () => _ProductSkeleton(title: title),
      error: (err, _) => const SizedBox.shrink(),
    );
  }
}

class _ProductListView extends StatelessWidget {
  final String title;
  final List<ProductData> products;

  const _ProductListView({required this.title, required this.products});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        _SectionHeader(title: title),
        const SizedBox(height: 8),
        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            clipBehavior: Clip.none,
            itemBuilder: (_, index) {
              final product = products[index];
              final priceInfo = PriceUtils.calculatePrice(
                product.price,
                product.discountPercentage,
              );
              return CustomContainer(
                width: 150,
                horizontalPadding: 8,
                verticalPadding: 8,
                margin: const EdgeInsets.only(right: 12),
                onClick: () {
                  GoRouter.of(context).pushNamed(
                    RoutesConstant.productDetail,
                    pathParameters: {'id': '${product.productId}'},
                    extra: product,
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Image
                    Center(
                      child: CustomImageView(
                        height: 100,
                        url: product.getFirstImageUrl,
                        cornerRadius: 8,
                        applyOverlay: true,
                        fit: BoxFit.cover,
                        width: 150,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Product Name
                    Text(
                      product.title ?? "",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        if (priceInfo.discountedPrice != null) ...[
                          Text(
                            priceInfo.discountedPrice
                                .toString()
                                .formatCurrency(),
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.colorPrimary,
                            ),
                            maxLines: 1,
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              priceInfo.originalPrice
                                  .toString()
                                  .formatCurrency(),
                              style: AppTextStyles.bodySmall.copyWith(
                                decoration: TextDecoration.lineThrough,
                                fontSize: 10,
                                color: Colors.grey,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ] else ...[
                          Text(
                            priceInfo.originalPrice.toString().formatCurrency(),
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.colorPrimary,
                            ),
                          ),
                        ],
                      ],
                    ),

                    // Price Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Text(
                              //   product.price.formatCurrency(),
                              //   style: AppTextStyles.bodyMedium.copyWith(
                              //     fontWeight: FontWeight.w600,
                              //     color: AppColors.colorPrimary,
                              //   ),
                              // ),
                              StockStatusBadge(
                                stockStatus: product.stockStatus,
                              ),
                            ],
                          ),
                        ),
                        Consumer(
                          builder: (_, WidgetRef ref, __) {
                            return ShrinkWidget(
                              onPressed: () {
                                ref
                                    .read(cartProvider)
                                    .addProductToCart(context, product);
                              },
                              child: CircleAvatar(
                                radius: 16,
                                backgroundColor: AppColors.colorSecondary,
                                child: const Icon(
                                  Icons.add_rounded,
                                  size: 16,
                                  color: AppColors.white,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ProductSkeleton extends StatelessWidget {
  final String title;

  const _ProductSkeleton({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(title: title),
        const SizedBox(height: 8),
        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 4,
            itemBuilder: (_, __) => Container(
              width: 150,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: AppTextStyles.titleSmall.copyWith(
              color: AppColors.colorPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        ShrinkWidget(
          onPressed: () {
            GoRouter.of(context).pushNamed(RoutesConstant.productSearch);
          },
          child: Text(
            "View More",
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.grey400,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
