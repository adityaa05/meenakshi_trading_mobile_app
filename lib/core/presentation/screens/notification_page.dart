import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_container.dart';
import '../../../shared/widgets/infinite_scroll_controller.dart';
import '../../domain/providers/product_providers.dart'; // <- contains `notificationProvider`
import '../models/notification_data.dart';

class NotificationPage extends ConsumerStatefulWidget {
  const NotificationPage({super.key});

  @override
  ConsumerState<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends ConsumerState<NotificationPage> {
  late InfiniteScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = InfiniteScrollController(
      onLoadMore: (_) => ref.read(notificationProvider.notifier).loadMore(),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(notificationProvider);

    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: "Notifications",
            onBackPressed: () => GoRouter.of(context).pop(),
            actionsList: [
              if (ref.watch(notificationProvider.notifier).hasAnyUnread())
                TextButton(
                  onPressed: () {
                    ref
                        .read(notificationProvider.notifier)
                        .markAllNotificationAsRead();
                  },
                  child: Text(
                    "Mask all as read",
                    style: AppTextStyles.labelLarge.copyWith(
                      color: context.primaryColor(),
                    ),
                  ),
                ),
            ],
          ),

          Expanded(
            child: state.when(
              loading: () => ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: 6,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, __) => const _NotificationCardSkeleton(),
              ),
              error: (e, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    "Failed to load notifications: $e",
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              data: (list) {
                if (list.isEmpty) return const _EmptyNotificationsState();
                return RefreshIndicator(
                  onRefresh: () => ref
                      .read(notificationProvider.notifier)
                      .fetchNotifications(reset: true),
                  child: ListView.separated(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _NotificationCard(data: list[i]),
                  ),
                );
              },
              onLoadingMore: (list) {
                return RefreshIndicator(
                  onRefresh: () => ref
                      .read(notificationProvider.notifier)
                      .fetchNotifications(reset: true),
                  child: ListView.separated(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: list.length + 1,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      if (i == list.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      return _NotificationCard(data: list[i]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.data});
  final NotificationData data;

  @override
  Widget build(BuildContext context) {
    final isUnread = (data.isRead ?? 0) == 0;
    final typeColor = _typeColor(data.type);

    return CustomContainer(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Leading icon + unread dot
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: typeColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  _typeIcon(data.type, isUnread),
                  color: typeColor,
                  size: 22,
                ),
              ),
              if (isUnread)
                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.errorColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + type chip
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        data.title ?? "Notification",
                        style: AppTextStyles.labelLarge.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.colorPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: typeColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        _typeLabel(data.type),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: typeColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                // Message
                Text(
                  data.message ?? "",
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                // Date + Status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      getDate(
                        data.createdAt,
                        returnFormat: "MMM dd, yyyy • hh:mm a",
                      ),
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.grey600,
                      ),
                    ),
                    if (isUnread)
                      Text(
                        "NEW",
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.errorColor,
                          fontWeight: FontWeight.w700,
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

  static IconData _typeIcon(String? type, bool unread) {
    switch (type) {
      case "system":
        return unread ? Icons.notifications_active : Icons.notifications_none;
      case "order":
        return Icons.receipt_long;
      case "promo":
        return Icons.campaign_outlined;
      default:
        return Icons.notifications_none;
    }
  }

  static Color _typeColor(String? type) {
    switch (type) {
      case "system":
        return AppColors.colorPrimary;
      case "order":
        return AppColors.colorSecondary;
      case "promo":
        return AppColors.infoColor;
      default:
        return AppColors.grey600;
    }
  }

  static String _typeLabel(String? type) {
    switch (type) {
      case "system":
        return "System";
      case "order":
        return "Order";
      case "promo":
        return "Promo";
      default:
        return "General";
    }
  }
}

class _NotificationCardSkeleton extends StatelessWidget {
  const _NotificationCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // icon + title chip skeleton
          Row(
            children: [
              _skeletonBox(width: 38, height: 38, radius: 10),
              const SizedBox(width: 12),
              Expanded(child: _skeletonBox(height: 16)),
              const SizedBox(width: 8),
              _skeletonBox(width: 64, height: 20, radius: 999),
            ],
          ),
          const SizedBox(height: 10),
          _skeletonBox(height: 14),
          const SizedBox(height: 8),
          _skeletonBox(width: 220, height: 14),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _skeletonBox(width: 140, height: 12),
              _skeletonBox(width: 36, height: 12),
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

class _EmptyNotificationsState extends StatelessWidget {
  const _EmptyNotificationsState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.notifications_off_outlined,
              size: 72,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              "No notifications yet",
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 8),
            Text(
              "We’ll let you know when there’s something new.",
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
