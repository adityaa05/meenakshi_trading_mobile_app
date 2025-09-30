// product_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/main/app_env.dart';
import 'package:meenakshitrading/shared/theme/app_colors.dart';
import 'package:meenakshitrading/shared/theme/app_text_styles.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
import 'package:meenakshitrading/shared/widgets/custom_container.dart';
import 'package:meenakshitrading/shared/widgets/custom_image_view.dart';
import 'package:meenakshitrading/shared/widgets/primary_button.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../../shared/utility/price_util.dart';
import '../../../shared/utility/ui_utils.dart';
import '../../domain/providers/product_providers.dart';
import '../../presentation/models/product_data.dart';
import '../models/cart_item_data.dart';

final _quatityProvider = StateProvider.autoDispose<int>((ref) {
  return 1;
});

final _isInCartProvider = StateProvider.autoDispose<bool>((ref) => false);

class ProductDetailPage extends ConsumerStatefulWidget {
  final ProductData? product;

  const ProductDetailPage({super.key, required this.product});

  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300)).then((_) {
        // ref.read(_quatityProvider.notifier).state =
        //     widget.product?.minQuantity ?? 1;
        syncQuantityWithCart();
      });

      ref
          .read(productDetailProvider.notifier)
          .loadProductDetail(
            context,
            fallbackProduct: widget.product,
            productId: widget.product?.productId,
          );
    });
  }

  void syncQuantityWithCart() {
    if (widget.product == null) return;

    final cartItems = ref.read(cartProvider).items;
    final idx = cartItems.indexWhere(
      (e) => e.productId == widget.product?.productId,
    );
    final CartItemData? existingItem = idx != -1 ? cartItems[idx] : null;

    if (existingItem != null) {
      ref.read(_quatityProvider.notifier).state =
          existingItem.quantity ?? widget.product?.minQuantity ?? 1;
      ref.read(_isInCartProvider.notifier).state = true;
    } else {
      ref.read(_quatityProvider.notifier).state =
          widget.product?.minQuantity ?? 1;
      ref.read(_isInCartProvider.notifier).state = false;
    }
  }

  List<Widget> _buildProductTags(ProductData product) {
    final tags = <Widget>[];

    if (product.premiumProduct?.toLowerCase() == "yes") {
      tags.add(
        const ProductTagChip(
          label: "Premium",
          color: Colors.deepPurple,
          icon: Icons.star,
        ),
      );
    }

    if (product.bestSellingProduct?.toLowerCase() == "yes") {
      tags.add(
        const ProductTagChip(
          label: "Best Selling",
          color: Colors.orange,
          icon: Icons.trending_up,
        ),
      );
    }

    if (product.featuredProduct?.toLowerCase() == "yes") {
      tags.add(
        const ProductTagChip(
          label: "Featured",
          color: Colors.blue,
          icon: Icons.new_releases,
        ),
      );
    }

    return tags;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productDetailProvider);

    return state.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) =>
          Scaffold(body: Center(child: Text("Error loading product"))),
      data: (product) {
        // ✅ now your existing UI with "product"
        return _buildProductDetailUI(product);
      },
    );
  }

  _buildProductDetailUI(ProductData product) {
    final priceInfo = PriceUtils.calculatePrice(
      product.price,
      product.discountPercentage,
    );

    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: widget.product?.title ?? "Detail",
            onBackPressed: () => GoRouter.of(context).pop(),
            actionsList: const [],
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image carousel (uses first image)
                  SizedBox(height: 260, child: _buildImageCarousel(product)),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 4,
                          runSpacing: 4,
                          children: _buildProductTags(product),
                        ),
                        // Title + stock badge
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                product.title ?? "-",
                                style: AppTextStyles.labelLarge.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.colorPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _stockBadge(product.stockStatus),
                          ],
                        ),
                        8.hGap(),
                        // Brand & Category chips + available qty
                        Row(
                          children: [
                            if ((product.brandName ?? "").isNotEmpty)
                              _chip(product.brandName!),
                            8.wGap(),
                            if ((product.categoryName ?? "").isNotEmpty)
                              _chip(product.categoryName!),
                            const Spacer(),
                            Text(
                              product.availableQuantity != null
                                  ? "${product.availableQuantity} units"
                                  : "",
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.grey500,
                              ),
                            ),
                          ],
                        ),

                        12.hGap(),

                        // Price
                        Row(
                          children: [
                            if (priceInfo.discountedPrice != null) ...[
                              Text(
                                priceInfo.discountedPrice
                                    .toString()
                                    .formatCurrency(),
                                style: AppTextStyles.titleMedium.copyWith(
                                  color: AppColors.colorPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                              ),
                              const SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  priceInfo.originalPrice
                                      .toString()
                                      .formatCurrency(),
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    decoration: TextDecoration.lineThrough,
                                    color: AppColors.grey500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              CustomContainer(
                                boxShadows: const [],
                                horizontalPadding: 8,
                                verticalPadding: 4,
                                radius: 12,
                                color: AppColors.errorColor.withValues(
                                  alpha: 0.1,
                                ),
                                child: Text(
                                  "${priceInfo.discount?.toStringAsFixed(0)}% Off",
                                  style: AppTextStyles.labelMedium.copyWith(
                                    color: AppColors.errorColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ] else ...[
                              Text(
                                priceInfo.originalPrice
                                    .toString()
                                    .formatCurrency(),
                                style: AppTextStyles.titleMedium.copyWith(
                                  color: AppColors.colorPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ],
                        ),
                        // if (priceInfo.discountedPrice != null)
                        //   Text(
                        //     "Saving: ${"${priceInfo.originalPrice! - priceInfo.discountedPrice!}".formatCurrency()} (${priceInfo.discount}%)",
                        //   ),
                        16.hGap(),
                        // Short description
                        if ((product.shortDescription ?? "")
                            .toString()
                            .isNotEmpty)
                          Text(
                            product.shortDescription.toString(),
                            style: AppTextStyles.bodyMedium,
                          )
                        else
                          Text(
                            "Premium quality product. Refer specifications below.",
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.grey700,
                            ),
                          ),

                        16.hGap(),

                        // Dynamic info section
                        _buildProductInfoSection(
                          title: "Product Information",
                          data: _buildProductInfoMap(product),
                        ),

                        12.hGap(),

                        // Technical specs
                        _buildBulletSection(
                          title: "Technical Specifications",
                          bullets: _extractSpecifications(product),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom action bar
          _buildBottomBar(product),
        ],
      ),
    );
  }

  Widget _buildImageCarousel(ProductData product) {
    final imgs = product.images ?? [];
    final imageUrl = (product.getFirstImageUrl);

    if (imgs.isEmpty && (imageUrl.isEmpty)) {
      return Container(
        color: AppColors.white,
        child: Center(
          child: CustomImageView(
            url: "",
            width: 180,
            height: 180,
            cornerRadius: 0.0,
          ),
        ),
      );
    }

    // If images are provided as paths, product.getFirstImageUrl should return full url.
    return PageView.builder(
      itemCount: imgs.isNotEmpty ? imgs.length : 1,
      itemBuilder: (_, idx) {
        final src = imgs.isNotEmpty ? (product.getFirstImageUrl) : imageUrl;
        return Container(
          color: AppColors.white,
          child: Center(
            child: CustomImageView(
              url: src,
              fit: BoxFit.contain,
              width: double.infinity,
              height: double.infinity,
              cornerRadius: 0.0,
            ),
          ),
        );
      },
    );
  }

  Widget _stockBadge(String? stockStatus) {
    final inStock = (stockStatus ?? "").toLowerCase().contains("in");
    final color = inStock ? AppColors.successColor : AppColors.errorColor;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        stockStatus ?? (inStock ? "In Stock" : "Out of Stock"),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _chip(String label) {
    return CustomContainer(
      boxShadows: const [],
      radius: 24,
      horizontalPadding: 10,
      verticalPadding: 8,

      child: Text(
        label,
        style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildBottomBar(ProductData product) {
    final minQ = product.minQuantity ?? 1;
    final maxQ = product.maxQuantity ?? 1;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.isDarkMode() ? AppColors.grey800 : AppColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(-3, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: context.width() * .32,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  left: 12,
                  right: 12,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    color: AppColors.grey100,
                    child: Center(
                      child: Consumer(
                        builder: (_, WidgetRef ref, __) {
                          return Text(
                            "${ref.watch(_quatityProvider)}",
                            style: AppTextStyles.bodyMedium,
                          );
                        },
                      ),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.centerLeft,
                  child: InkWell(
                    onTap: () {
                      if (ref.read(_quatityProvider) > minQ) {
                        ref.read(_quatityProvider.notifier).state =
                            ref.read(_quatityProvider) - minQ;
                      } else {
                        showToast("This product requires at least $minQ units");
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 2,
                          color: AppColors.colorSecondary,
                        ),
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(6),
                      child: const Icon(
                        Icons.remove_rounded,
                        color: AppColors.colorSecondary,
                        size: 18,
                      ),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      if (ref.read(_quatityProvider) < maxQ) {
                        ref.read(_quatityProvider.notifier).state =
                            ref.read(_quatityProvider) + minQ;
                      } else {
                        showToast(
                          "You can order a maximum of $maxQ units per order.",
                        );
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.colorSecondary,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(6),
                      child: const Icon(
                        Icons.add_rounded,
                        color: AppColors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Expanded(
          //   child: PrimaryButton(
          //     btnText: "Add to cart",
          //     onPressed: () async {
          //       final result = await ref
          //           .read(cartProvider)
          //           .addProductToCart(
          //             context,
          //             product,
          //             quantity: ref.read(_quatityProvider),
          //           );
          //       if (result == true) {
          //         ref.read(_quatityProvider.notifier).state =
          //             product.minQuantity ?? 1;
          //       }
          //     },
          //     height: 48,
          //     textSize: 15,
          //     radius: 12,
          //   ),
          // ),
          Expanded(
            child: Consumer(
              builder: (_, ref, __) {
                final isInCart = ref.watch(_isInCartProvider);

                return PrimaryButton(
                  btnText: isInCart ? "Update Cart" : "Add to Cart",

                  onPressed: () async {
                    final result = await ref
                        .read(cartProvider)
                        .addProductToCart(
                          context,
                          product,
                          quantity: ref.read(_quatityProvider),
                        );
                    if (result == true) {
                      ref.read(_quatityProvider.notifier).state =
                          product.minQuantity ?? 1;
                    }
                  },
                  height: 48,
                  textSize: 15,
                  radius: 12,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductInfoSection({
    required String title,
    required Map<String, String> data,
  }) {
    final entries = data.entries.toList();
    return CustomContainer(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.labelLarge.copyWith(
              color: AppColors.colorPrimary,
            ),
          ),
          12.hGap(),
          Column(
            children: List.generate((entries.length / 2).ceil(), (rowIndex) {
              final firstIndex = rowIndex * 2;
              final secondIndex = firstIndex + 1;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildInfoItem(
                        entries[firstIndex].key,
                        entries[firstIndex].value,
                      ),
                    ),
                    if (secondIndex < entries.length)
                      Expanded(
                        child: _buildInfoItem(
                          entries[secondIndex].key,
                          entries[secondIndex].value,
                        ),
                      )
                    else
                      const Spacer(),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // Widget _buildInfoItem(String label, String value) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(
  //         label,
  //         style: AppTextStyles.labelMedium.copyWith(color: AppColors.grey600),
  //       ),
  //       Text(value, style: AppTextStyles.bodyMedium),
  //     ],
  //   );
  // }
  Widget _buildInfoItem(String label, String value) {
    final isLink = label.toLowerCase() == "barcode" && value != "-";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.labelMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.colorSecondary,
          ),
        ),
        const SizedBox(height: 6),
        if (isLink)
          CustomContainer(
            onClick: () async {
              final url = EnvInfo.assetUrl + value;
              if (await canLaunchUrlString(url)) {
                openUrl(url);
              } else {
                showToast("Failed to load barcode");
              }
            },
            radius: 8,
            boxShadows: const [],
            color: AppColors.colorPrimary.withValues(alpha: 0.1),
            hasBorder: true,
            horizontalPadding: 8,
            verticalPadding: 6,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.qr_code,
                  size: 16,
                  color: AppColors.colorPrimary,
                ),
                const SizedBox(width: 6),
                Text(
                  "View Barcode",
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.colorPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          )
        else
          Text(value, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }

  Widget _buildBulletSection({
    required String title,
    required List<String> bullets,
  }) {
    return CustomContainer(
      radius: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.labelLarge.copyWith(
              color: AppColors.colorPrimary,
            ),
          ),
          8.hGap(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: bullets.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.only(top: 8),
                      decoration: BoxDecoration(
                        color: AppColors.colorPrimary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    8.wGap(),
                    Expanded(child: Text(item)),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Map<String, String> _buildProductInfoMap(ProductData p) {
    return {
      "Minimum Order": "${p.minQuantity ?? 1} units",
      "Available Stock": p.availableQuantity != null
          ? "${p.availableQuantity} units"
          : "-",
      "Material": p.materialName ?? "-",
      "Brand": p.brandName ?? "-",
      "Category": p.categoryName ?? "-",
      "Sub Category": p.subCategoryName ?? "-",
      "Weight": (p.weight != null) ? "${p.weight}" : "-",
      "Size": p.size?.toString() ?? "-",
      "Type": p.productTypeId ?? "-",
      "Barcode": p.barcodeUrl ?? "-",
    };
  }

  List<String> _extractSpecifications(ProductData p) {
    final raw = p.technicalSpecification ?? "";

    // Remove all HTML tags like <p>, <li>, <br>, etc.
    final cleaned = raw.replaceAll(RegExp(r"<[^>]*>"), "\n");

    // Split on newlines or commas
    final parts = cleaned
        .split(RegExp(r'[\n,]+'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    if (parts.isEmpty) return ["No technical specification found"];
    return parts;
  }
}

class ProductTagChip extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;

  const ProductTagChip({
    super.key,
    required this.label,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      margin: const EdgeInsets.only(right: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
