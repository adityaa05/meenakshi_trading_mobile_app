import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_app_bar.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/widgets/custom_container.dart';
import '../../../shared/widgets/infinite_scroll_controller.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../domain/providers/product_providers.dart';
import '../models/order_data/order_data.dart';

class MyOrderPage extends ConsumerStatefulWidget {
  const MyOrderPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MyOrderPageState();
}

class _MyOrderPageState extends ConsumerState<MyOrderPage> {
  late InfiniteScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _scrollController = InfiniteScrollController(
      onLoadMore: (page) {
        if (ref.read(orderProvider).canLoadMore) {
          ref.read(orderProvider).fetchOrders();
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
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: "My Orders",
            onBackPressed: () {
              GoRouter.of(context).pop();
            },
            actionsList: const [],
          ),
          Expanded(
            child: Consumer(
              builder: (_, ref, __) {
                final notifier = ref.watch(orderProvider);
                final state = notifier.state;

                return state.when(
                  loading: () => _buildSkeletonList(),
                  error: (e, _) => Center(child: Text("Error: $e")),
                  data: (orders) {
                    if (orders.isEmpty) {
                      return const _EmptyOrdersState();
                    }
                    return RefreshIndicator(
                      onRefresh: () => notifier.fetchOrders(refresh: true),
                      child: ListView.separated(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(16),
                        itemCount: orders.length + 1,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          if (i == orders.length) {
                            return notifier.canLoadMore
                                ? const Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  )
                                : const SizedBox();
                          }
                          return _orderCard(context, orders[i]);
                        },
                      ),
                    );
                  },
                  onLoadingMore: (orders) => Column(
                    children: [
                      Expanded(
                        child: ListView.separated(
                          controller: _scrollController,
                          padding: const EdgeInsets.all(16),
                          itemCount: orders.length + 1,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (_, i) {
                            if (i == orders.length) {
                              return const Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                            return _orderCard(context, orders[i]);
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonList() => ListView.separated(
    padding: const EdgeInsets.all(16),
    itemCount: 6,
    separatorBuilder: (_, __) => const SizedBox(height: 12),
    itemBuilder: (_, __) => const _OrderCardSkeleton(),
  );

  Widget _orderCard(BuildContext context, OrderData order) {
    final orderStatus = order.status?.toLowerCase();
    return CustomContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order Number + Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  order.orderNumber ?? "-",
                  style: AppTextStyles.labelLarge.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.colorPrimary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _statusColor(order.status).withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  order.status ?? "",
                  style: TextStyle(
                    fontSize: 12,
                    color: _statusColor(order.status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Business name
          Text(order.businessName ?? "", style: AppTextStyles.bodyMedium),
          const SizedBox(height: 4),
          // Amount + Date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  order.totalAmount.formatCurrency(),
                  style: AppTextStyles.labelLarge,
                ),
              ),
              Text(
                _formatDate(order.orderDate),
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.grey500,
                ),
              ),
            ],
          ),
          const Divider(height: 20),
          // Payment + remarks
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: Text("Payment: ${order.paymentMethod}")),
              Expanded(
                child: Text(
                  order.remarks ?? "",
                  textAlign: TextAlign.end,
                  style: AppTextStyles.bodySmall,
                ),
              ),
            ],
          ),
          if (orderStatus == "confirmed" ||
              orderStatus == "shipped" ||
              orderStatus == "delivered")
            Padding(
              padding: const EdgeInsets.only(top: 5.0),
              child: PrimaryButton(
                btnText: "Download Challan",
                onPressed: () {
                  ref.read(orderProvider).downloadChallan(context, order);
                },
                height: 40,
                textSize: 14,
              ),
            ),
        ],
      ),
    );
  }

  Color _statusColor(String? status) {
    switch (status?.toLowerCase()) {
      case "delivered":
        return const Color(0xFF1B9E3E); // green
      case "booked":
        return const Color(0xFF6B7785); // grayish
      case "shipped":
        return const Color(0xFF5856D6); // purple
      case "confirmed":
        return const Color(0xFF3399FF); // blue
      case "cancel":
      case "cancelled":
        return const Color(0xFFE55353); // red
      default:
        return AppColors.grey500; // fallback
    }
  }

  String _formatDate(DateTime? dt) {
    if (dt == null) return "";
    return "${dt.day}-${dt.month}-${dt.year}";
  }
}

class _OrderCardSkeleton extends StatelessWidget {
  const _OrderCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // order number + status chip
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _skeletonBox(width: 120, height: 16),
              _skeletonBox(width: 60, height: 20, radius: 12),
            ],
          ),
          const SizedBox(height: 12),
          _skeletonBox(width: 160, height: 14),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _skeletonBox(width: 80, height: 14),
              _skeletonBox(width: 100, height: 14),
            ],
          ),
        ],
      ),
    );
  }

  Widget _skeletonBox({
    double width = double.infinity,
    double height = 14,
    double radius = 6,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

class _EmptyOrdersState extends StatelessWidget {
  const _EmptyOrdersState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long, size: 72, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              "No orders found",
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 8),
            Text(
              "Your orders will appear here once you place them.",
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }
}
