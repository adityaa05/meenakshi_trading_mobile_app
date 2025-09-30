import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/domain/providers/auth_providers.dart';
import 'package:meenakshitrading/main/routes_constant.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../../../shared/theme/app_assets.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_container.dart';
import '../../../shared/widgets/custom_local_image_view.dart';
import '../../../shared/widgets/shrink_widget.dart';
import '../../domain/providers/product_providers.dart';
import '../models/notification_data.dart';
import '../widgets/banner_section.dart';
import '../widgets/dashboard_category_grid.dart';
import '../widgets/dashboard_product_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomAppBar(),
        Expanded(
          child: Consumer(
            builder: (context, ref, _) {
              return RefreshIndicator(
                onRefresh: () {
                  ref.invalidate(dashboardProductProvider);
                  ref.invalidate(notificationProvider);
                  ref.invalidate(categoryProvider);
                  ref.invalidate(userDataProvider);
                  return Future.value();
                },
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello,",
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.grey500,
                        ),
                      ),
                      Consumer(
                        builder: (context, ref, _) {
                          return Text(
                            ref.watch(userDataProvider).asData?.value?.name ??
                                "User",
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                          );
                        },
                      ),
                      12.hGap(),
                      Consumer(
                        builder: (context, ref, _) {
                          final ordersNotifier = ref.watch(orderProvider);

                          final totalOrders = ordersNotifier.orders.length;
                          final totalValue = ordersNotifier.orders.fold<double>(
                            0,
                            (sum, o) =>
                                sum +
                                (double.tryParse(o.totalAmount ?? "0") ?? 0),
                          );

                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _dashboardStat(
                                context,
                                "Last Orders",
                                "$totalOrders",
                              ),
                              12.wGap(),
                              _dashboardStat(
                                context,
                                "Orders Value",
                                "$totalValue".formatCurrency(),
                              ),
                            ],
                          );
                        },
                      ),
                      Hero(
                        tag: "search_view",
                        child: CustomContainer(
                          hasBorder: true,
                          margin: const EdgeInsets.symmetric(vertical: 24),
                          onClick: () {
                            GoRouter.of(
                              context,
                            ).pushNamed(RoutesConstant.productSearch);
                          },
                          child: Row(
                            children: [
                              CustomLocalImageView(
                                assetName: AppAssets.searchIcon,
                                width: null,
                                height: null,
                              ),
                              12.wGap(),
                              Text("Search..."),
                            ],
                          ),
                        ),
                      ),
                      Text(
                        "Browse Products By Category",
                        style: AppTextStyles.titleSmall.copyWith(
                          color: AppColors.colorPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      8.hGap(),
                      const DashboardCategoryGrid(),
                      const SizedBox(height: 8),
                      const BannerSection(),
                      Consumer(
                        builder: (_, WidgetRef ref, __) {
                          return DashboardProductSection(
                            title: "Best Selling Products",
                            products: ref
                                .watch(dashboardProductProvider)
                                .bestSellingProducts,
                          );
                        },
                      ),
                      Consumer(
                        builder: (_, WidgetRef ref, __) {
                          return DashboardProductSection(
                            title: "Featured Products",
                            products: ref
                                .watch(dashboardProductProvider)
                                .featuredProducts,
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      RecentActivitySection(),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _dashboardStat(BuildContext context, String title, String value) {
    return Expanded(
      child: CustomContainer(
        horizontalPadding: 8,
        verticalPadding: 8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.grey500),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class RecentActivitySection extends ConsumerWidget {
  const RecentActivitySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(notificationProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                "Recent Activities",
                style: AppTextStyles.titleSmall.copyWith(
                  color: AppColors.colorPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            ShrinkWidget(
              onPressed: () {
                GoRouter.of(context).pushNamed(RoutesConstant.notifications);
              },
              child: Text(
                "View All",
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.grey400,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        state.when(
          loading: () =>
              Column(children: List.generate(3, (_) => _activitySkeleton())),
          error: (e, _) => Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              "Failed to load activities",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          data: (list) {
            if (list.isEmpty) {
              return Text(
                "No recent activities",
                style: AppTextStyles.bodyMedium,
              );
            }

            // Filter only order activities
            return _buildList(list);
          },
          onLoadingMore: (list) {
            return _buildList(list);
          },
        ),
      ],
    );
  }

  _buildList(List<NotificationData> list) {
    final orderActivities =
        list.where((n) => n.type?.toLowerCase() == "order").toList()
          ..sort((a, b) => b.createdAt!.compareTo(a.createdAt!));

    // Keep only latest 3
    final recent = orderActivities.take(3).toList();

    return Column(
      children: recent.map((n) {
        return _activityItem(n);
      }).toList(),
    );
  }

  Widget _activityItem(NotificationData n) {
    return CustomContainer(
      margin: const EdgeInsets.only(bottom: 12),
      width: double.infinity,
      child: Row(
        children: [
          CustomContainer(
            horizontalPadding: 0,
            verticalPadding: 0,
            radius: 8,
            boxShadows: const [],
            color: AppColors.colorSecondary.withValues(alpha: 0.15),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(_typeIcon(n.type), color: AppColors.colorSecondary),
            ),
          ),
          12.wGap(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  n.title ?? "Notification",
                  style: AppTextStyles.bodyMedium,
                ),
                if (n.message != null && n.message!.isNotEmpty)
                  Text(
                    n.message!,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.grey500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _activitySkeleton() {
    return CustomContainer(
      margin: const EdgeInsets.only(bottom: 12),
      width: double.infinity,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          12.wGap(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 14, width: 120, color: Colors.grey.shade300),
                const SizedBox(height: 6),
                Container(height: 12, width: 180, color: Colors.grey.shade200),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _typeIcon(String? type) {
    switch (type) {
      case "system":
        return Icons.notifications;
      case "order":
        return Icons.receipt_long;
      case "promo":
        return Icons.local_offer_outlined;
      default:
        return Icons.info_outline;
    }
  }
}
