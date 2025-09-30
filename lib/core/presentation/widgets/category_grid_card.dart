import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../main/routes_constant.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/widgets/custom_container.dart';
import '../../../shared/widgets/custom_image_view.dart';
import '../../../shared/widgets/custom_local_image_view.dart';
import '../../domain/providers/product_providers.dart';
import '../models/category_ui_model.dart';

class CategoryGridCard extends ConsumerWidget {
  final CategoryUIModel category;
  const CategoryGridCard({super.key, required this.category});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomContainer(
      horizontalPadding: 4,
      verticalPadding: 4,
      onClick: () {
        if (category.name != "All Categories") {
          GoRouter.of(
            context,
          ).pushNamed(RoutesConstant.productSearch, extra: category);
        } else {
          ref.read(dashboardProvider).setPage(1);
        }
      },
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: category.color,
              ),
              width: double.infinity,
              child: (category.name == "All Categories"
                  ? Center(
                      child: CustomLocalImageView(
                        assetName: category.imageUrl,
                        color: AppColors.successColor,
                      ),
                    )
                  : CustomImageView(
                      url: category.imageUrl,
                      height: 24,
                      width: 24,
                      cornerRadius: 8,
                    )),
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Text(
                category.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
