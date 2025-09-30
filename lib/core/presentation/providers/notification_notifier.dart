import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/domain/models/pagination_state.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/notification_data.dart';

class NotificationNotifier
    extends StateNotifier<PaginationState<List<NotificationData>>> {
  final ProductRepository _repository;

  int _page = 1;
  bool _isLoadingMore = false;
  bool _hasMore = true;

  NotificationNotifier(this._repository)
    : super(const PaginationState.loading()) {
    fetchNotifications(reset: true);
  }

  Future<void> fetchNotifications({bool reset = false}) async {
    if (reset) {
      _page = 1;
      _hasMore = true;
      state = const PaginationState.loading();
    }

    if (!_hasMore) return;

    try {
      final response = await _repository.getAllNotifications(
        page: _page,
        limit: 10,
      );

      if (reset) {
        state = PaginationState.data(response.items);
      } else {
        final current = state.maybeWhen(
          data: (items) => items,
          onLoadingMore: (items) => items,
          orElse: () => <NotificationData>[],
        );
        state = PaginationState.data([...current, ...response.items]);
      }

      // update pagination info
      _hasMore = _page < response.totalPages;
      if (_hasMore) _page++;
    } catch (e, stk) {
      if (reset) {
        state = PaginationState.error(e, stk);
      } else {
        // keep existing data but show loading more failed
        state = state.maybeWhen(
          data: (items) => PaginationState.data(items),
          orElse: () => PaginationState.error(e, stk),
        );
      }
    }
  }

  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMore) return;

    _isLoadingMore = true;

    final current = state.maybeWhen(
      data: (items) => items,
      orElse: () => <NotificationData>[],
    );

    state = PaginationState.onLoadingMore(current);

    await fetchNotifications();
    _isLoadingMore = false;
  }

  bool hasAnyUnread() {
    final current = state.maybeWhen(
      data: (items) => items,
      onLoadingMore: (items) => items,
      orElse: () => <NotificationData>[],
    );
    return current.indexWhere((e) => e.isRead == 0) != -1;
  }

  Future<void> markAllNotificationAsRead() async {
    final current = state.maybeWhen(
      data: (items) => items,
      onLoadingMore: (items) => items,
      orElse: () => <NotificationData>[],
    );
    for (var element in current) {
      if (element.notificationId != null) {
        await _repository.readNotification(
          notificationId: element.notificationId,
        );
      }
    }
    fetchNotifications(reset: true);
  }
}
