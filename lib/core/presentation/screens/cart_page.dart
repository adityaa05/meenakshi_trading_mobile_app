import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/providers/product_providers.dart';
import 'package:meenakshitrading/core/presentation/models/cart_item_data.dart';
import 'package:meenakshitrading/core/presentation/models/product_data.dart';
import 'package:meenakshitrading/core/presentation/widgets/stock_status_badge.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:meenakshitrading/shared/utility/price_util.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
import 'package:meenakshitrading/shared/widgets/custom_container.dart';
import 'package:meenakshitrading/shared/widgets/custom_image_view.dart';
import 'package:meenakshitrading/shared/widgets/empty_view.dart';
import 'package:meenakshitrading/shared/widgets/expanded_view.dart';
import 'package:meenakshitrading/shared/widgets/primary_button.dart';
import 'package:meenakshitrading/shared/widgets/shrink_widget.dart';

import '../../../main/routes_constant.dart';
import '../providers/cart_notifier.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    if (cart.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(title: "My Cart", actionsList: const []),

          /// Cart List
          Expanded(
            child: cart.items.isEmpty
                ? const EmptyView(message: "Your cart is empty")
                : RefreshIndicator(
                    onRefresh: () {
                      ref.invalidate(cartProvider);
                      return Future.value();
                    },
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        children: List.generate(cart.items.length, (index) {
                          return CartListItem(item: cart.items[index]);
                        }),
                      ),
                    ),
                  ),
          ),

          /// Bottom Order Summary
          if (cart.items.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: context.isDarkMode()
                    ? AppColors.grey800
                    : AppColors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Order Summary",
                          style: AppTextStyles.labelLarge.copyWith(
                            color: AppColors.colorPrimary,
                          ),
                        ),
                      ),
                      CustomContainer(
                        horizontalPadding: 5,
                        verticalPadding: 5,
                        color: AppColors.colorPrimary,
                        boxShadows: const [],

                        onClick: () {
                          ref.read(orderSummaryExpandedState.notifier).state =
                              !ref.read(orderSummaryExpandedState);
                        },
                        child: Icon(
                          ref.watch(orderSummaryExpandedState)
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  Consumer(
                    builder: (context, ref, _) {
                      return ExpandedView(
                        expand: ref.watch(orderSummaryExpandedState),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _summaryRow(
                              "Original Price",
                              cart.items.totalOriginal
                                  .toString()
                                  .formatCurrency(),
                            ),
                            _summaryRow(
                              "You Save",
                              cart.items.totalSavings
                                  .toString()
                                  .formatCurrency(),
                              isBold: true,
                            ),
                            _summaryRow(
                              "Avg. Discount",
                              "${cart.items.avgDiscountPercent.toStringAsFixed(1)}%",
                            ),
                            _summaryRow("Tax", "₹0"),
                            Divider(color: AppColors.grey300),
                          ],
                        ),
                      );
                    },
                  ),

                  _summaryRow(
                    "Final Total",
                    // cart.totalAmount.toString().formatCurrency(),
                    cart.items.totalDiscounted.toString().formatCurrency(),
                    isBold: true,
                  ),

                  PrimaryButton(
                    btnText: "Proceed to Checkout",
                    onPressed: () {
                      GoRouter.of(context).pushNamed(RoutesConstant.checkout);
                    },
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isBold
                ? AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold)
                : AppTextStyles.bodySmall,
          ),
          Text(
            value,
            style: isBold
                ? AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold)
                : AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}

class CartListItem extends ConsumerWidget {
  final CartItemData item;
  const CartListItem({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int quantity = item.quantity ?? 1;

    final priceInfo = PriceUtils.calculatePrice(
      item.currentPrice,
      item.discountPercentage,
    );

    final minQty = item.minQuantity ?? 1;

    return CustomContainer(
      borderColor: Colors.transparent,
      margin: const EdgeInsets.only(bottom: 12),
      horizontalPadding: 8,
      verticalPadding: 8,
      onClick: () {
        GoRouter.of(context).pushNamed(
          RoutesConstant.productDetail,
          pathParameters: {'id': '${item.productId}'},
          extra: ProductData.fromMap(item.toMap()),
        );
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Product Image
          CustomImageView(
            url: item.getItemImage,
            width: 70,
            height: 70,
            cornerRadius: 8,
          ),
          8.wGap(),

          /// Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title ?? "",
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                    if (priceInfo.discountedPrice != null)
                      CustomContainer(
                        color: AppColors.errorColor.withValues(alpha: 0.1),
                        horizontalPadding: 6,
                        verticalPadding: 2,
                        boxShadows: const [],
                        child: Text(
                          "${priceInfo.discount?.toStringAsFixed(0)}% Off",
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.errorColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                Row(
                  children: [
                    if (priceInfo.discountedPrice != null) ...[
                      Text(
                        priceInfo.discountedPrice.toString().formatCurrency(),
                        style: AppTextStyles.titleSmall.copyWith(
                          color: context.primaryColor(),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          priceInfo.originalPrice.toString().formatCurrency(),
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
                if (priceInfo.discountedPrice != null)
                  Builder(
                    builder: (context) {
                      final unitSavings =
                          (priceInfo.originalPrice ?? 0) -
                          (priceInfo.discountedPrice ?? 0);
                      final totalSavings = unitSavings * (item.quantity ?? 1);

                      return Row(
                        children: [
                          Expanded(
                            child: Text(
                              "You save ${totalSavings.toString().formatCurrency()}",
                              style: AppTextStyles.labelSmall.copyWith(
                                color: AppColors.successColor,
                              ),
                            ),
                          ),
                          StockStatusBadge(stockStatus: item.stockStatus),
                        ],
                      );
                    },
                  )
                else
                  StockStatusBadge(stockStatus: item.stockStatus),
                8.hGap(),
                Row(
                  children: [
                    SizedBox(
                      width: context.width() * .25,
                      child: Stack(
                        children: [
                          Positioned(
                            left: 10,
                            right: 10,
                            top: 0,
                            bottom: 0,
                            child: Container(
                              color: AppColors.grey100,
                              child: Center(
                                child: Text(
                                  "${item.quantity}",
                                  style: AppTextStyles.bodyMedium,
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              ref
                                  .read(cartProvider)
                                  .updateQuantity(
                                    context,
                                    item.cartItemId,
                                    quantity - minQty, // decrement by minQty
                                  );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 2,
                                  color: AppColors.colorSecondary,
                                ),
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.remove_rounded,
                                color: AppColors.colorSecondary,
                                size: 20,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            bottom: 0,
                            child: InkWell(
                              onTap: () {
                                ref
                                    .read(cartProvider)
                                    .updateQuantity(
                                      context,
                                      item.cartItemId,
                                      quantity + minQty, // increment by minQty
                                    );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.colorSecondary,
                                  shape: BoxShape.circle,
                                ),
                                padding: const EdgeInsets.all(2),
                                child: const Icon(
                                  Icons.add_rounded,
                                  color: AppColors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    ShrinkWidget(
                      tooltip: "Remove Item",
                      onPressed: () {
                        ref
                            .read(cartProvider)
                            .removeItem(context, item.cartItemId);
                      },
                      child: CircleAvatar(
                        backgroundColor: AppColors.grey400,
                        radius: 15,
                        child: Icon(
                          Icons.close_rounded,
                          color: AppColors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
