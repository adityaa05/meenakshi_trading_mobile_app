import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/shared/utility/common_dialogs.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/download_progress_dialog.dart';

import '../../../services/document_downloader.dart';
import '../../../shared/domain/models/pagination_state.dart';
import '../../../shared/utility/base_notifier.dart';
import '../../../shared/utility/ui_utils.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/order_data/order_data.dart';
import '../models/paginated_response.dart';
import 'download_notifier.dart';

class OrdersNotifier extends BaseNotifier {
  final ProductRepository _repo;
  final Ref _ref;

  OrdersNotifier(this._repo, this._ref) {
    fetchOrders();
  }

  PaginationState<List<OrderData>> state =
      const PaginationState.loading(); // initial

  int _page = 1;
  bool _isFetching = false;
  bool _hasMore = true;

  List<OrderData> _orders = [];
  List<OrderData> get orders => _orders;

  Future<void> fetchOrders({bool refresh = false}) async {
    if (_isFetching) return;
    _isFetching = true;

    if (refresh) {
      _page = 1;
      _hasMore = true;
      state = const PaginationState.loading();
      notifyListeners();
    } else if (_page > 1) {
      // when loading more
      state.maybeWhen(
        data: (items) => state = PaginationState.onLoadingMore(items),
        orElse: () {},
      );
      notifyListeners();
    }

    final PaginatedResponse<OrderData> res = await _repo.getAllOrders(
      page: _page,
    );

    if (_page == 1) {
      _orders = res.items;
      state = PaginationState.data(res.items);
    } else {
      final current = state.maybeWhen(
        data: (items) => items,
        onLoadingMore: (items) => items,
        orElse: () => <OrderData>[],
      );
      _orders.addAll(res.items);
      state = PaginationState.data([...current, ...res.items]);
    }

    _hasMore = _page < res.totalPages;
    if (_hasMore) _page++;

    _isFetching = false;
    notifyListeners();
  }

  bool get canLoadMore => _hasMore && !_isFetching;

  /// Download challan PDF for given order
  Future<void> downloadChallan(BuildContext context, OrderData order) async {
    showLoaderDialog(context, "Please wait...");
    final orderData = await _repo.getOrderDetail(orderId: order.orderId);
    if (context.mounted) {
      GoRouter.of(context).pop();
    }
    if (orderData == null) {
      showToast("Failed to fetch order info, please try again");
      debugLog("Order Data null");
      return;
    }

    if (orderData.challan == null) {
      showToast("Challan not available, please try again later");
      debugLog("Challan Data null");
      return;
    }
    final url = orderData.challan!.getFilePath;
    if (url.trim().isEmpty) {
      showToast("Challan currently not available, please try again");
      debugLog("Url is empty");
      return;
    }
    if (!context.mounted) return;
    CommonDialogs.showCustomDialog(
      context,
      Consumer(
        builder: (_, WidgetRef ref, __) {
          final downloadState = ref.watch(downloadNotifierProvider);
          return DownloadProgressDialog(
            received: downloadState.received,
            total: downloadState.total,
          );
        },
      ),
      isCancellable: false,
    );
    final downloadNotifier = _ref.read(downloadNotifierProvider.notifier);

    // Reset before starting
    downloadNotifier.reset();

    final success = await DocumentDownloader().downloadFile(
      url,
      onProgress: (received, total) {
        downloadNotifier.updateProgress(received, total);
      },
    );

    if (context.mounted) {
      GoRouter.of(context).pop();
    }

    if (success) {
      downloadNotifier.complete();
      showToast("Challan downloaded successfully!");
    } else {
      showToast("Download failed or permission denied.");
      downloadNotifier.reset();
    }
  }
}
