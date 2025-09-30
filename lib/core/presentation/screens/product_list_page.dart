// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:meenakshitrading/core/presentation/providers/cart_notifier.dart';
// import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';
// import 'package:meenakshitrading/shared/widgets/custom_image_view.dart';

// import '../../../shared/theme/app_colors.dart';
// import '../../../shared/theme/app_text_styles.dart';
// import '../../../shared/widgets/custom_container.dart';
// import '../../../shared/widgets/shrink_widget.dart';
// import '../../domain/providers/product_providers.dart';

// class ProductListScreen extends ConsumerWidget {
//   const ProductListScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CustomAppBar(
//             title: "All Products",
//             onBackPressed: () {
//               GoRouter.of(context).pop();
//             },
//           ),
//           Expanded(
//             child: Consumer(
//               builder: (_, WidgetRef ref, __) {
//                 final notifier = ref.watch(productProvider);

//                 if (notifier.isLoading) {
//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 final products = notifier.products;
//                 return ListView.separated(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: products.length,
//                   separatorBuilder: (_, __) => const SizedBox(height: 16),
//                   itemBuilder: (_, index) {
//                     final product = products[index];

//                     return CustomContainer(
//                       onClick: () {
//                         // GoRouter.of(context).push(
//                         //   MaterialPageRoute(
//                         //     builder: (_) => ProductDetailScreen(
//                         //       categoryName: product.categoryName ?? "Product",
//                         //       product: product,
//                         //     ),
//                         //   ),
//                         // );
//                       },
//                       child: Row(
//                         children: [
//                           /// Product Image
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(8),
//                             child: CustomImageView(
//                               url: product.getFirstImageUrl,
//                               height: 80,
//                               width: 80,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           const SizedBox(width: 12),

//                           /// Product Info
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 /// Title
//                                 Text(
//                                   product.title ?? "Unnamed Product",
//                                   maxLines: 2,
//                                   overflow: TextOverflow.ellipsis,
//                                   style: AppTextStyles.bodyLarge.copyWith(
//                                     fontWeight: FontWeight.bold,
//                                     color: AppColors.colorPrimary,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 6),

//                                 /// Price
//                                 Text(
//                                   product.price ?? "—",
//                                   style: AppTextStyles.bodyMedium.copyWith(
//                                     color: AppColors.colorPrimary,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),

//                                 /// Stock Status
//                                 Row(
//                                   children: [
//                                     if (product.stockStatus != null)
//                                       Text(
//                                         product.stockStatus!,
//                                         style: AppTextStyles.bodySmall.copyWith(
//                                           color:
//                                               product.stockStatus == "In Stock"
//                                               ? AppColors.successColor
//                                               : AppColors.errorColor,
//                                         ),
//                                       ),
//                                     const Spacer(),
//                                     ShrinkWidget(
//                                       onPressed: () {
//                                         ref
//                                             .read(cartProvider)
//                                             .addProduct(product);
//                                       },
//                                       child: CircleAvatar(
//                                         radius: 16,
//                                         backgroundColor:
//                                             AppColors.colorSecondary,
//                                         child: const Icon(
//                                           Icons.add_rounded,
//                                           size: 16,
//                                           color: AppColors.white,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
